import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database/database_provider.dart';

part 'privacy_provider.g.dart';

@Riverpod(keepAlive: true)
class SembunyikanNominal extends _$SembunyikanNominal {
  static const _kunci = 'sembunyikan_nominal';

  @override
  bool build() {
    ref.watch(appDatabaseProvider);
    _muatDariDb();
    return false;
  }

  Future<void> _muatDariDb() async {
    try {
      final db = ref.read(appDatabaseProvider);
      final saved = await db.getPengaturan(_kunci);
      if (!ref.mounted) return;
      if (saved != null) {
        state = saved == 'true';
      }
    } catch (_) {
      // Abaikan jika DB belum siap atau sudah ditutup (mis. saat teardown test).
    }
  }

  Future<void> toggle() async {
    final baru = !state;
    state = baru;
    try {
      await ref
          .read(appDatabaseProvider)
          .setPengaturan(_kunci, baru.toString());
    } catch (_) {
      // Abaikan kegagalan penulisan latar saat dispose.
    }
  }
}
