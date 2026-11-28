import 'package:flutter/material.dart';

import '../models/domain_models.dart';
import '../theme/app_theme.dart';

class FilterBlokChips extends StatelessWidget {
  const FilterBlokChips({
    super.key,
    required this.blok,
    required this.selectedId,
    required this.onChanged,
  });

  final List<BlokKebun> blok;
  final int? selectedId;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    if (blok.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: const Text('Semua Blok'),
              selected: selectedId == null,
              onSelected: (_) => onChanged(null),
              labelStyle: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: selectedId == null
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
            ),
          ),
          for (final item in blok)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(item.namaBlok),
                selected: selectedId == item.id,
                onSelected: (_) => onChanged(item.id),
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selectedId == item.id
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
