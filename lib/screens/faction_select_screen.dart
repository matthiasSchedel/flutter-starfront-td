import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/profile_bloc.dart';
import '../models/faction.dart';
import '../utils/navigation_utils.dart';

class FactionSelectScreen extends StatelessWidget {
  const FactionSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => popOrGo(context, '/'),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Choose Faction'),
        actions: [
          IconButton(
            onPressed: () => context.go('/'),
            icon: const Icon(Icons.home),
          ),
        ],
      ),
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
                    context.push('/campaign');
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
