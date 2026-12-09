import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../core/extensions/sawitku_extensions.dart';
import '../core/theme/app_motion.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/glass_widgets.dart';
import '../features/blok_lahan/presentation/blok_lahan_screen.dart';
import '../features/catatan/presentation/catatan_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/panen/presentation/panen_screen.dart';
import '../features/perawatan/presentation/perawatan_screen.dart';

/// Menginisialisasi lokal dan kebutuhan dasar aplikasi Sawitku sebelum `runApp`.
Future<void> initializeSawitku() async {
  await initializeDateFormatting('id_ID');
}

class SawitkuApp extends ConsumerWidget {
  const SawitkuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(sawitkuAppConfigProvider);

    return MaterialApp(
      title: config.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID'), Locale('en', 'US')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const SawitkuShell(),
    );
  }
}

class SawitkuShell extends StatefulWidget {
  const SawitkuShell({super.key});

  @override
  State<SawitkuShell> createState() => _SawitkuShellState();
}

class _SawitkuShellState extends State<SawitkuShell> {
  int _selectedIndex = 0;

  static const _screens = <Widget>[
    DashboardScreen(),
    PerawatanScreen(),
    PanenScreen(),
    BlokLahanScreen(),
    CatatanScreen(),
  ];

  static const _items = <_DockNavItem>[
    _DockNavItem(icon: Icons.space_dashboard_rounded, label: 'Dashboard'),
    _DockNavItem(icon: Icons.eco_rounded, label: 'Perawatan'),
    _DockNavItem(icon: Icons.agriculture_rounded, label: 'Panen'),
    _DockNavItem(icon: Icons.map_rounded, label: 'Blok Lahan'),
    _DockNavItem(icon: Icons.sticky_note_2_rounded, label: 'Catatan'),
  ];

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    final stack = IndexedStack(index: _selectedIndex, children: _screens);

    return EucalyptusBackdrop(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          extendBody: true,
          body: reduceMotion
              ? stack
              : TweenAnimationBuilder<double>(
                  key: ValueKey(_selectedIndex),
                  tween: Tween<double>(begin: 0.0, end: 1.0),
                  duration: AppMotion.fast,
                  curve: AppMotion.easeOut,
                  builder: (context, t, child) {
                    return Opacity(
                      opacity: 0.72 + (0.28 * t),
                      child: Transform.translate(
                        offset: Offset(0, (1 - t) * 6),
                        child: child,
                      ),
                    );
                  },
                  child: stack,
                ),
          bottomNavigationBar: _FloatingGlassNavDock(
            items: _items,
            selectedIndex: _selectedIndex,
            onSelected: (index) {
              if (_selectedIndex == index) return;
              setState(() => _selectedIndex = index);
            },
          ),
        ),
      ),
    );
  }
}

class _DockNavItem {
  const _DockNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class _FloatingGlassNavDock extends StatelessWidget {
  const _FloatingGlassNavDock({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_DockNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    final pillDuration = reduceMotion ? Duration.zero : AppMotion.medium;
    final alignX = -1.0 + (2.0 * selectedIndex / (items.length - 1));

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDark.withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
              child: Container(
                height: 66,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xD9FFFFFF), Color(0xBDFFFFFF)],
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                  border: Border.all(color: AppColors.glassBorder, width: 1.2),
                ),
                child: Stack(
                  children: [
                    AnimatedAlign(
                      alignment: Alignment(alignX, 0),
                      duration: pillDuration,
                      curve: AppMotion.easeOut,
                      child: FractionallySizedBox(
                        widthFactor: 1 / items.length,
                        heightFactor: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight.withValues(
                              alpha: 0.88,
                            ),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.16),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        for (var i = 0; i < items.length; i++)
                          Expanded(
                            child: _DockItemButton(
                              item: items[i],
                              selected: i == selectedIndex,
                              onTap: () => onSelected(i),
                            ),
                          ),
                      ],
                    ),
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

class _DockItemButton extends StatelessWidget {
  const _DockItemButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _DockNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.fast;
    final color = selected ? AppColors.primaryDark : AppColors.textSecondary;

    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: selected ? 1.06 : 1.0,
                duration: duration,
                curve: AppMotion.easeOut,
                child: Icon(item.icon, size: 20, color: color),
              ),
              const SizedBox(height: 3),
              AnimatedDefaultTextStyle(
                duration: duration,
                curve: AppMotion.easeOut,
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 10.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: color,
                  letterSpacing: -0.1,
                ),
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
