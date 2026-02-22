import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/game/systems/ability_system.dart';

void main() {
  test('ability cooldown lifecycle', () {
    final system = AbilitySystem();
    expect(system.canUse('orbital_strike'), isTrue);
    expect(system.trigger('orbital_strike', 45), isTrue);
    expect(system.canUse('orbital_strike'), isFalse);
    system.update(22.5);
    expect(system.canUse('orbital_strike'), isFalse);
    system.update(22.5);
    expect(system.canUse('orbital_strike'), isTrue);
  });
}
