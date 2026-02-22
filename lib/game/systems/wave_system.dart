import '../../models/wave.dart';

typedef SpawnEnemy = void Function(WaveGroup group, int waveNumber);
typedef WaveComplete = void Function(Wave wave);

class WaveSystem {
  WaveSystem({
    required this.waves,
    required this.spawnEnemy,
    required this.onWaveComplete,
  });

  final List<Wave> waves;
  final SpawnEnemy spawnEnemy;
  final WaveComplete onWaveComplete;

  int _waveIndex = 0;
  int _groupIndex = 0;
  int _spawnedInGroup = 0;
  double _timer = 0;
  bool _started = false;

  bool get finished => _waveIndex >= waves.length;

  int get currentWaveNumber =>
      finished ? waves.length : waves[_waveIndex].waveNumber;

  void start() {
    _started = true;
    _timer = 0;
  }

  void update(double dt) {
    if (!_started || finished) {
      return;
    }

    _timer -= dt;
    if (_timer > 0) {
      return;
    }

    final wave = waves[_waveIndex];
    final group = wave.groups[_groupIndex];

    if (_spawnedInGroup < group.count) {
      spawnEnemy(group, wave.waveNumber);
      _spawnedInGroup += 1;
      _timer = group.spawnInterval;
      return;
    }

    _groupIndex += 1;
    _spawnedInGroup = 0;

    if (_groupIndex >= wave.groups.length) {
      onWaveComplete(wave);
      _waveIndex += 1;
      _groupIndex = 0;
      _timer = wave.timeBetweenGroups;
      return;
    }

    _timer = wave.timeBetweenGroups;
  }
}
