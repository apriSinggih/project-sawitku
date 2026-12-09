import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Konfigurasi identitas aplikasi yang dapat ditimpa oleh aplikasi turunan.
class SawitkuAppConfig {
  const SawitkuAppConfig({
    this.appTitle = 'Sawitku',
    this.subtitle = 'Manajemen kebun sawit',
  });

  final String appTitle;
  final String subtitle;
}

/// Provider konfigurasi aplikasi; default memakai identitas versi offline publik.
final sawitkuAppConfigProvider = Provider<SawitkuAppConfig>(
  (ref) => const SawitkuAppConfig(),
);

/// Slot aksi tambahan pada header Dashboard (kosong pada versi offline publik).
final dashboardHeaderActionsProvider = Provider<List<WidgetBuilder>>(
  (ref) => const [],
);
