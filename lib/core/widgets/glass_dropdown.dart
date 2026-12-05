import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_motion.dart';
import '../theme/app_theme.dart';

class GlassSelectOption<T> {
  const GlassSelectOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.icon,
    this.destructive = false,
  });

  final T value;
  final String label;
  final String? subtitle;
  final IconData? icon;
  final bool destructive;
}

Future<({bool selected, T? value})> showGlassPickerSheet<T>(
  BuildContext context, {
  required String title,
  String? subtitle,
  required List<GlassSelectOption<T>> options,
  T? selectedValue,
  bool showSelection = true,
}) async {
  final result = await showModalBottomSheet<({bool selected, T? value})>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.28),
    builder: (context) => _GlassPickerSheet<T>(
      title: title,
      subtitle: subtitle,
      options: options,
      selectedValue: selectedValue,
      showSelection: showSelection,
    ),
  );
  return result ?? (selected: false, value: null);
}

class _GlassPickerSheet<T> extends StatelessWidget {
  const _GlassPickerSheet({
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selectedValue,
    required this.showSelection,
  });

  final String title;
  final String? subtitle;
  final List<GlassSelectOption<T>> options;
  final T? selectedValue;
  final bool showSelection;

  @override
  Widget build(BuildContext context) {
    final maxListHeight = MediaQuery.sizeOf(context).height * 0.56;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppRadius.xl),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xF2FFFFFF), Color(0xE8EFF5F2)],
            ),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.xl),
            ),
            border: Border(top: BorderSide(color: AppColors.glassBorder)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 10),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 14, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            if (subtitle != null) ...[
                              const SizedBox(height: 2),
                              Text(
                                subtitle!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Tutup',
                        onPressed: () => Navigator.of(context).pop(),
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.glassSurface,
                          side: const BorderSide(color: AppColors.border),
                        ),
                        icon: const Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: maxListHeight),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                    itemCount: options.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final option = options[index];
                      final isSelected =
                          showSelection && option.value == selectedValue;
                      return _GlassOptionTile(
                        option: option,
                        selected: isSelected,
                        onTap: () => Navigator.of(
                          context,
                        ).pop((selected: true, value: option.value)),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassOptionTile<T> extends StatelessWidget {
  const _GlassOptionTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final GlassSelectOption<T> option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    final bgColor = option.destructive
        ? AppColors.dangerLight.withValues(alpha: 0.65)
        : selected
        ? AppColors.primaryLight.withValues(alpha: 0.78)
        : AppColors.glassSurface;
    final borderColor = option.destructive
        ? AppColors.danger.withValues(alpha: 0.28)
        : selected
        ? AppColors.primary.withValues(alpha: 0.35)
        : AppColors.border;
    final titleColor = option.destructive
        ? AppColors.danger
        : selected
        ? AppColors.primaryDark
        : AppColors.textPrimary;
    final iconColor = option.destructive
        ? AppColors.danger
        : selected
        ? AppColors.primaryDark
        : AppColors.textSecondary;
    final iconBg = option.destructive
        ? AppColors.danger.withValues(alpha: 0.12)
        : selected
        ? Colors.white.withValues(alpha: 0.85)
        : AppColors.primaryLight.withValues(alpha: 0.55);

    return PressableScale(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.md),
          onTap: onTap,
          child: AnimatedContainer(
            duration: reduceMotion ? Duration.zero : AppMotion.fast,
            curve: AppMotion.easeOut,
            constraints: const BoxConstraints(minHeight: 54),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                if (option.icon != null) ...[
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Icon(option.icon, size: 18, color: iconColor),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: selected
                              ? FontWeight.w800
                              : FontWeight.w700,
                          color: titleColor,
                        ),
                      ),
                      if (option.subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          option.subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (selected) ...[
                  const SizedBox(width: 10),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GlassSelectFormField<T> extends StatefulWidget {
  const GlassSelectFormField({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    required this.label,
    required this.sheetTitle,
    this.sheetSubtitle,
    this.hint,
    this.icon,
    this.validator,
    this.compact = false,
  });

  final T? value;
  final List<GlassSelectOption<T>> options;
  final ValueChanged<T?> onChanged;
  final String label;
  final String sheetTitle;
  final String? sheetSubtitle;
  final String? hint;
  final IconData? icon;
  final FormFieldValidator<T>? validator;
  final bool compact;

  @override
  State<GlassSelectFormField<T>> createState() =>
      _GlassSelectFormFieldState<T>();
}

class _GlassSelectFormFieldState<T> extends State<GlassSelectFormField<T>> {
  bool _isOpen = false;

  GlassSelectOption<T>? _findSelected() {
    if (widget.value == null) return null;
    for (final option in widget.options) {
      if (option.value == widget.value) return option;
    }
    return null;
  }

  Future<void> _openSheet(FormFieldState<T> state) async {
    if (_isOpen) return;
    FocusScope.of(context).unfocus();
    setState(() => _isOpen = true);
    final result = await showGlassPickerSheet<T>(
      context,
      title: widget.sheetTitle,
      subtitle: widget.sheetSubtitle,
      options: widget.options,
      selectedValue: widget.value,
    );
    if (!mounted) return;
    setState(() => _isOpen = false);
    if (result.selected) {
      widget.onChanged(result.value);
      state.didChange(result.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = _findSelected();
    final reduceMotion = AppMotion.reduceMotion(context);

    return FormField<T>(
      initialValue: widget.value,
      validator: (_) => widget.validator?.call(widget.value),
      builder: (state) {
        final decoration = InputDecoration(
          labelText: widget.label,
          errorText: state.errorText,
          prefixIcon: widget.icon == null ? null : Icon(widget.icon, size: 19),
          contentPadding: widget.compact
              ? const EdgeInsets.symmetric(horizontal: 12, vertical: 15)
              : null,
          suffixIcon: AnimatedRotation(
            turns: _isOpen ? 0.5 : 0.0,
            duration: reduceMotion ? Duration.zero : AppMotion.fast,
            curve: AppMotion.easeOut,
            child: const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 19,
              color: AppColors.textSecondary,
            ),
          ),
        );

        return PressableScale(
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: () => _openSheet(state),
            child: InputDecorator(
              isFocused: _isOpen,
              isEmpty: selected == null && widget.hint == null,
              decoration: decoration,
              child: Text(
                selected?.label ?? widget.hint ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: selected != null
                      ? FontWeight.w600
                      : FontWeight.w400,
                  color: selected != null
                      ? AppColors.textPrimary
                      : AppColors.textTertiary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
