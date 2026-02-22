import 'package:flutter/material.dart';

import '../models/faction.dart';

String commanderAssetForFaction(Faction faction) =>
    'assets/ui/commander_${faction.name}.png';

Color accentColorForFaction(Faction faction) {
  switch (faction) {
    case Faction.terran:
      return const Color(0xFF60A5FA);
    case Faction.synthari:
      return const Color(0xFFC084FC);
    case Faction.xenos:
      return const Color(0xFF34D399);
  }
}

String factionFlavor(Faction faction) {
  switch (faction) {
    case Faction.terran:
      return 'Balanced ballistics and frontline control';
    case Faction.synthari:
      return 'High-tech energy with chain pressure';
    case Faction.xenos:
      return 'Aggressive bio damage and swarm tempo';
  }
}
