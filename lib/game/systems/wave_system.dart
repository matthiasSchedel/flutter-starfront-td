import '../../models/wave.dart';

typedef SpawnEnemy = void Function(WaveGroup group, int waveNumber);
typedef WaveComplete = void Function(Wave wave);

class _WaveRuntime {
  _WaveRuntime(this.waveIndex);

  final int waveIndex;
  int groupIndex = 0;
  int spawnedInGroup = 0;
  double timer = 0;
}

class WaveSystem {
  WaveSystem({
    required this.waves,
    required this.spawnEnemy,
    required this.onWaveComplete,
  });

  static const double _defaultNextWaveCountdown = 12;

  final List<Wave> waves;
  final SpawnEnemy spawnEnemy;
  final WaveComplete onWaveComplete;

  final List<_WaveRuntime> _activeRuntimes = <_WaveRuntime>[];
  int _nextWaveToStart = 0;
  double _nextWaveCountdown = 0;
  bool _started = false;

  bool get finished =>
      _nextWaveToStart >= waves.length && _activeRuntimes.isEmpty;

  int get currentWaveNumber {
    if (_activeRuntimes.isNotEmpty) {
      final maxWaveIndex = _activeRuntimes
          .map((runtime) => runtime.waveIndex)
          .reduce((a, b) => a > b ? a : b);
      return waves[maxWaveIndex].waveNumber;
    }
    if (_nextWaveToStart < waves.length) {
      return waves[_nextWaveToStart].waveNumber;
    }
    return waves.isEmpty ? 0 : waves.last.waveNumber;
  }

  bool get canSendEarly =>
      _nextWaveToStart < waves.length && _nextWaveCountdown > 0;

  double get nextWaveCountdown => _nextWaveCountdown;

  int get activeWaveCount => _activeRuntimes.length;

  void start() {
    if (_started || waves.isEmpty) {
      return;
    }
    _started = true;
    _startNextWave();
  }

  double sendNextWaveEarly() {
    if (!canSendEarly) {
      return 0;
    }
    final remaining = _nextWaveCountdown;
    _nextWaveCountdown = 0;
    _startNextWave();
    return remaining;
  }

  void update(double dt) {
    if (!_started || finished) {
      return;
    }

    if (_nextWaveCountdown > 0) {
      _nextWaveCountdown -= dt;
      if (_nextWaveCountdown <= 0 &&
          _nextWaveToStart < waves.length &&
          _activeRuntimes.isEmpty) {
        _startNextWave();
      }
    }

    if (_nextWaveCountdown <= 0 &&
        _nextWaveToStart < waves.length &&
        _activeRuntimes.isEmpty) {
      _startNextWave();
    }

    final runtimes = List<_WaveRuntime>.from(_activeRuntimes);
    for (final runtime in runtimes) {
      runtime.timer -= dt;
      if (runtime.timer > 0) {
        continue;
      }

      final wave = waves[runtime.waveIndex];
      final group = wave.groups[runtime.groupIndex];

      if (runtime.spawnedInGroup < group.count) {
        spawnEnemy(group, wave.waveNumber);
        runtime.spawnedInGroup += 1;
        runtime.timer = group.spawnInterval;
        continue;
      }

      runtime.groupIndex += 1;
      runtime.spawnedInGroup = 0;

      if (runtime.groupIndex >= wave.groups.length) {
        onWaveComplete(wave);
        _activeRuntimes.remove(runtime);
      } else {
        runtime.timer = wave.timeBetweenGroups;
      }
    }
  }

  void _startNextWave() {
    if (_nextWaveToStart >= waves.length) {
      return;
    }
    _activeRuntimes.add(_WaveRuntime(_nextWaveToStart));
    _nextWaveToStart += 1;
    _nextWaveCountdown = _nextWaveToStart < waves.length
        ? _defaultNextWaveCountdown
        : 0;
  }
}
