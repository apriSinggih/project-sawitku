import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_motion.dart';
import '../theme/app_theme.dart';

enum GlassTone { light, strong, tinted, dark, warm }

class EucalyptusBackdrop extends StatelessWidget {
  const EucalyptusBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const RepaintBoundary(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.canvasTop, AppColors.canvasBottom],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -90,
                    right: -70,
                    child: _AmbientWash(
                      size: 300,
                      color: AppColors.orbPrimary,
                      opacity: 0.42,
                    ),
                  ),
                  Positioned(
                    top: 240,
                    left: -110,
                    child: _AmbientWash(
                      size: 320,
                      color: AppColors.orbSecondary,
                      opacity: 0.45,
                    ),
                  ),
                  Positioned(
                    bottom: -90,
                    right: -50,
                    child: _AmbientWash(
                      size: 280,
                      color: AppColors.orbWarm,
                      opacity: 0.34,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _AmbientWash extends StatelessWidget {
  const _AmbientWash({
    required this.size,
    required this.color,
    required this.opacity,
  });

  final double size;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: opacity * 0.35),
            color.withValues(alpha: 0),
          ],
          stops: const [0.0, 0.48, 1.0],
        ),
      ),
    );
  }
}

class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = AppRadius.lg,
    this.blur = false,
    this.blurSigma = 18.0,
    this.tone = GlassTone.light,
    this.color,
    this.borderColor,
    this.onTap,
    this.showShadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool blur;
  final double blurSigma;
  final GlassTone tone;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;
  final bool showShadow;

  Gradient _gradientForTone() {
    if (color != null) {
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color!, color!.withValues(alpha: 0.92)],
      );
    }

    switch (tone) {
      case GlassTone.light:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xD6FFFFFF), Color(0xAEFFFFFF)],
        );
      case GlassTone.strong:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xEBFFFFFF), Color(0xD6FFFFFF)],
        );
      case GlassTone.tinted:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xD1ECF5F1), Color(0xB3DCECE5)],
        );
      case GlassTone.warm:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xDCFAF2E6), Color(0xC2F3E4CE)],
        );
      case GlassTone.dark:
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.glassDarkTop, AppColors.glassDark],
        );
    }
  }

  Color _defaultBorderColor() {
    if (borderColor != null) return borderColor!;
    switch (tone) {
      case GlassTone.dark:
        return Colors.white.withValues(alpha: 0.22);
      case GlassTone.warm:
        return AppColors.accent.withValues(alpha: 0.24);
      case GlassTone.tinted:
        return AppColors.primary.withValues(alpha: 0.16);
      case GlassTone.light:
      case GlassTone.strong:
        return AppColors.glassBorder;
    }
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    final isDark = tone == GlassTone.dark;

    Widget surface = DecoratedBox(
      decoration: BoxDecoration(
        gradient: _gradientForTone(),
        borderRadius: radius,
        border: Border.all(color: _defaultBorderColor()),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 16,
            right: 16,
            height: 1,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0),
                      Colors.white.withValues(alpha: isDark ? 0.34 : 0.85),
                      Colors.white.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(padding: padding, child: child),
        ],
      ),
    );

    if (onTap != null) {
      surface = Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          splashColor: (isDark ? Colors.white : AppColors.primary).withValues(
            alpha: 0.08,
          ),
          highlightColor: (isDark ? Colors.white : AppColors.primary)
              .withValues(alpha: 0.04),
          onTap: onTap,
          child: surface,
        ),
      );
    }

    Widget clipped = ClipRRect(
      borderRadius: radius,
      child: blur
          ? BackdropFilter(
              filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
              child: surface,
            )
          : surface,
    );

    if (showShadow) {
      clipped = DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? AppColors.primaryDark.withValues(alpha: 0.20)
                  : AppColors.glassShadow,
              blurRadius: isDark ? 24 : 18,
              offset: Offset(0, isDark ? 10 : 6),
            ),
          ],
        ),
        child: clipped,
      );
    }

    if (onTap == null) return clipped;
    return PressableScale(child: clipped);
  }
}

class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.leading,
    this.showBack,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? leading;
  final bool? showBack;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final canPop = showBack ?? Navigator.of(context).canPop();

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.canvasTop.withValues(alpha: 0.74),
            border: const Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: SafeArea(
            bottom: false,
            child: SizedBox(
              height: kToolbarHeight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    if (leading != null)
                      leading!
                    else if (canPop)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: IconButton(
                          tooltip: 'Kembali',
                          onPressed: () => Navigator.of(context).maybePop(),
                          icon: const Icon(
                            Icons.arrow_back_rounded,
                            size: 20,
                            color: AppColors.textPrimary,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.glassSurface,
                            side: const BorderSide(color: AppColors.border),
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (subtitle != null)
                            Text(
                              subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                    ...?actions,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GlassActionButton extends StatelessWidget {
  const GlassActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      tone: GlassTone.dark,
      blur: true,
      blurSigma: 16,
      borderRadius: AppRadius.pill,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      onTap: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }
}

class GlassBottomBarContainer extends StatelessWidget {
  const GlassBottomBarContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.glassSurfaceStrong,
            border: const Border(top: BorderSide(color: AppColors.border)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
