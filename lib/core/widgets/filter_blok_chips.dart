import 'package:flutter/material.dart';

import '../models/domain_models.dart';
import '../theme/app_motion.dart';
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
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _FrostedFilterPill(
              label: 'Semua Blok',
              selected: selectedId == null,
              onTap: () => onChanged(null),
            ),
          ),
          for (final item in blok)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _FrostedFilterPill(
                label: item.namaBlok,
                selected: selectedId == item.id,
                onTap: () => onChanged(item.id),
              ),
            ),
        ],
      ),
    );
  }
}

class _FrostedFilterPill extends StatelessWidget {
  const _FrostedFilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.easeOut,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDark : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected ? AppColors.primaryDark : AppColors.border,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.primaryDark.withValues(alpha: 0.18),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
