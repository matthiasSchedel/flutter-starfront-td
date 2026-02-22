import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/profile_bloc.dart';
import '../models/faction.dart';

class FactionSelectScreen extends StatelessWidget {
  const FactionSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Faction')),
      body: GridView.count(
        crossAxisCount: 3,
        padding: const EdgeInsets.all(24),
        children: Faction.values
            .map((faction) {
              return Card(
                child: InkWell(
                  onTap: () {
                    context.read<ProfileBloc>().add(
                      ProfileEvent.selectFaction(faction),
                    );
                    context.go('/campaign');
                  },
                  child: Center(
                    child: Text(
                      faction.displayName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}
