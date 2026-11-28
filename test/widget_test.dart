import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sawitku/core/database/app_database.dart';
import 'package:sawitku/core/database/database_provider.dart';
import 'package:sawitku/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase database;

  setUpAll(() async {
    await initializeDateFormatting('id_ID');
  });

  setUp(() {
    database = AppDatabase.forTesting();
  });

  tearDown(() async {
    await database.close();
  });

  testWidgets('menampilkan empat tab utama dan alur tambah blok', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsWidgets);
    expect(find.text('Perawatan'), findsWidgets);
    expect(find.text('Panen'), findsWidgets);
    expect(find.text('Blok Lahan'), findsWidgets);
    expect(find.text('Mulai dari blok kebun Anda'), findsOneWidget);

    await tester.tap(find.text('Blok Lahan').last);
    await tester.pumpAndSettle();

    expect(find.text('Belum ada blok lahan'), findsOneWidget);

    await tester.tap(find.text('Tambah Blok').last);
    await tester.pumpAndSettle();

    expect(find.text('Informasi Blok'), findsOneWidget);
    expect(find.text('Simpan Blok'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('validasi form blok menolak input kosong', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Blok Lahan').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah Blok').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Blok'));
    await tester.pumpAndSettle();

    expect(find.text('Nama blok wajib diisi'), findsOneWidget);
    expect(find.text('Isi luas > 0'), findsOneWidget);
    expect(find.text('Isi jumlah > 0'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
