import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sawitku/sawitku.dart';

class FakeLocalBackupFilePicker implements LocalBackupFilePicker {
  FakeLocalBackupFilePicker(this.exportDir);

  final Directory exportDir;
  File? lastSavedFile;
  File? fileToPick;

  @override
  Future<String?> saveBackupFile({
    required String suggestedFileName,
    required Uint8List bytes,
  }) async {
    await exportDir.create(recursive: true);
    final file = File(p.join(exportDir.path, suggestedFileName));
    await file.writeAsBytes(bytes, flush: true);
    lastSavedFile = file;
    return file.path;
  }

  @override
  Future<File?> pickBackupFile() async => fileToPick;
}

Future<void> _waitUntilLocalIdle(
  WidgetTester tester,
  ProviderContainer container,
) async {
  await tester.pump();
  for (var i = 0; i < 200; i++) {
    if (!container.read(localBackupControllerProvider).isBusy) {
      await tester.pumpAndSettle();
      return;
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 25)),
    );
    await tester.pump(const Duration(milliseconds: 25));
  }
  final state = container.read(localBackupControllerProvider);
  throw StateError(
    'Timed out waiting for LocalBackupController '
    '(export=${state.isExporting}, validate=${state.isValidating}, '
    'restore=${state.isRestoring}, err=${state.errorMessage})',
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late File liveDbFile;
  late DatabaseBackupHelper backupHelper;
  late FakeLocalBackupFilePicker fakePicker;

  setUpAll(() async {
    await initializeSawitku();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('sawitku_local_backup_');
    liveDbFile = File(p.join(tempDir.path, 'docs', kDatabaseFileName));
    await liveDbFile.parent.create(recursive: true);

    backupHelper = DatabaseBackupHelper(
      resolveDbFile: () async => liveDbFile,
      resolveTempDir: () async => Directory(p.join(tempDir.path, 'tmp')),
    );
    fakePicker = FakeLocalBackupFilePicker(
      Directory(p.join(tempDir.path, 'exports')),
    );
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  testWidgets(
    'alur penuh cadangan lokal: simpan ke perangkat, ubah data, lalu pulihkan',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWith((ref) {
            final db = AppDatabase(NativeDatabase(liveDbFile));
            ref.onDispose(db.close);
            return db;
          }),
          databaseBackupHelperProvider.overrideWithValue(backupHelper),
          localBackupFilePickerProvider.overrideWithValue(fakePicker),
        ],
      );
      addTearDown(() async {
        await tester.runAsync(() async => container.dispose());
      });

      final blokId = await tester.runAsync(() async {
        final dbAwal = container.read(appDatabaseProvider);
        return dbAwal.blokLahanDao.insertBlok(
          BlokLahanCompanion.insert(
            namaBlok: 'Blok Cadangan Lokal',
            luasHektar: 4.5,
            jumlahPokok: 580,
            tahunTanam: 2019,
          ),
        );
      });

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const SawitkuApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Buka halaman Cadangan Lokal dari header Dashboard.
      await tester.tap(find.text('Cadangan'));
      await tester.pumpAndSettle();

      expect(find.text('Cadangan Lokal'), findsOneWidget);
      expect(find.text('Simpan Cadangan ke Perangkat'), findsOneWidget);

      // Ekspor snapshot ke penyimpanan perangkat (mock).
      await tester.tap(find.text('Simpan Cadangan ke Perangkat'));
      await _waitUntilLocalIdle(tester, container);

      expect(fakePicker.lastSavedFile, isNotNull);
      expect(fakePicker.lastSavedFile!.existsSync(), isTrue);
      expect(find.textContaining('Cadangan terakhir:'), findsOneWidget);

      // Ubah data lokal setelah export.
      final sebelumRestore = await tester.runAsync(() async {
        final db = container.read(appDatabaseProvider);
        await db.blokLahanDao.deleteBlok(blokId!);
        await db.blokLahanDao.insertBlok(
          BlokLahanCompanion.insert(
            namaBlok: 'Blok Sementara',
            luasHektar: 1.0,
            jumlahPokok: 120,
            tahunTanam: 2024,
          ),
        );
        return db.blokLahanDao.watchAll().first;
      });
      expect(sebelumRestore!.map((b) => b.namaBlok), ['Blok Sementara']);

      // Arahkan file picker ke hasil export, tutup SnackBar, lalu pulihkan.
      fakePicker.fileToPick = fakePicker.lastSavedFile;
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Pilih File & Pulihkan'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Pilih File & Pulihkan'));
      await _waitUntilLocalIdle(tester, container);

      expect(find.text('Pulihkan cadangan ini?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Pulihkan'));
      await _waitUntilLocalIdle(tester, container);

      final sesudahRestore = await tester.runAsync(() async {
        final dbDipulihkan = container.read(appDatabaseProvider);
        return dbDipulihkan.blokLahanDao.watchAll().first;
      });
      expect(sesudahRestore!.map((b) => b.namaBlok), ['Blok Cadangan Lokal']);

      // Kembali ke Dashboard tanpa error.
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Sawitku'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );

  testWidgets('file non-SQLite ditolak sebelum dialog konfirmasi pulihkan', (
    tester,
  ) async {
    final corruptFile = File(p.join(tempDir.path, 'rusak.sqlite'));
    corruptFile.writeAsStringSync('bukan database sqlite' * 10);
    fakePicker.fileToPick = corruptFile;

    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWith((ref) {
          final db = AppDatabase(NativeDatabase(liveDbFile));
          ref.onDispose(db.close);
          return db;
        }),
        databaseBackupHelperProvider.overrideWithValue(backupHelper),
        localBackupFilePickerProvider.overrideWithValue(fakePicker),
      ],
    );
    addTearDown(() async {
      await tester.runAsync(() async => container.dispose());
    });

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cadangan'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Pilih File & Pulihkan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pilih File & Pulihkan'));
    await _waitUntilLocalIdle(tester, container);

    expect(
      find.text('File cadangan bukan database SQLite yang valid.'),
      findsWidgets,
    );
    expect(find.text('Pulihkan cadangan ini?'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
