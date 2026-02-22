enum Faction { terran, synthari, xenos }

extension FactionX on Faction {
  String get id => name;

  String get displayName {
    switch (this) {
      case Faction.terran:
        return 'Terrans';
      case Faction.synthari:
        return 'Synthari';
      case Faction.xenos:
        return 'Xenos';
    }
  }
}
