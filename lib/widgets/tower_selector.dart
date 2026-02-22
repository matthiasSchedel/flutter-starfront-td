import 'package:flutter/material.dart';

import '../models/tower.dart';

class TowerSelector extends StatelessWidget {
  const TowerSelector({
    super.key,
    required this.towers,
    required this.onSelected,
    required this.selectedTowerId,
    this.thumbnailFor,
  });

  final List<TowerDefinition> towers;
  final void Function(TowerDefinition tower) onSelected;
  final String? selectedTowerId;
  final String? Function(TowerDefinition tower)? thumbnailFor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 86,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final tower = towers[index];
          final selected = tower.id == selectedTowerId;
          final thumbnailPath = thumbnailFor?.call(tower);
          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => onSelected(tower),
            child: Ink(
              width: 170,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xCC1E293B)
                    : const Color(0xB3111827),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: selected
                      ? const Color(0xFF38BDF8)
                      : const Color(0x3356CCF2),
                ),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 34,
                      height: 34,
                      color: const Color(0x50111827),
                      child: thumbnailPath == null
                          ? const Icon(Icons.gps_fixed, size: 18)
                          : Image.asset(
                              thumbnailPath,
                              key: Key('tower_thumbnail_${tower.id}'),
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  const Icon(Icons.gps_fixed, size: 18),
                            ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tower.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${tower.baseCost}g',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFFCBD5E1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemCount: towers.length,
      ),
    );
  }
}
