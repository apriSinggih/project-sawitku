import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');
  runApp(const ProviderScope(child: SawitkuApp()));
}

class SawitkuApp extends StatelessWidget {
  const SawitkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    const palmGreen = Color(0xFF1B5E20);

    return MaterialApp(
      title: 'Sawitku',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: palmGreen,
          primary: palmGreen,
          secondary: const Color(0xFFF57F17),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7F5),
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 1,
          margin: EdgeInsets.zero,
        ),
      ),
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
  static const _sections = [
    _Section('Dashboard', Icons.dashboard_outlined),
    _Section('Perawatan', Icons.grass),
    _Section('Panen', Icons.agriculture),
    _Section('Blok Lahan', Icons.map_outlined),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final section = _sections[_selectedIndex];

    return Scaffold(
      appBar: AppBar(title: Text(section.label)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                section.icon,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Fondasi Sawitku siap',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Data kebun tersimpan secara lokal di perangkat.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: [
          for (final section in _sections)
            NavigationDestination(
              icon: Icon(section.icon),
              label: section.label,
            ),
        ],
      ),
    );
  }
}

class _Section {
  const _Section(this.label, this.icon);

  final String label;
  final IconData icon;
}
