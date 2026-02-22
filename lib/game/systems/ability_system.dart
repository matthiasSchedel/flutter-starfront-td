class AbilitySystem {
  final Map<String, double> _cooldowns = {
    'orbital_strike': 0,
    'slow_field': 0,
    'repair_drone': 0,
    'emp_burst': 0,
  };

  void update(double dt) {
    for (final key in _cooldowns.keys.toList(growable: false)) {
      final next = _cooldowns[key]! - dt;
      _cooldowns[key] = next > 0 ? next : 0;
    }
  }

  bool canUse(String abilityId) => (_cooldowns[abilityId] ?? 0) <= 0;

  bool trigger(String abilityId, double cooldownSeconds) {
    if (!canUse(abilityId)) {
      return false;
    }
    _cooldowns[abilityId] = cooldownSeconds;
    return true;
  }

  double cooldownRemaining(String abilityId) => _cooldowns[abilityId] ?? 0;
}
