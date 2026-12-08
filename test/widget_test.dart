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

  testWidgets('CRUD histori perawatan dan jadwal perawatan di tab Perawatan', (
    tester,
  ) async {
    final blokId = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Uji',
        luasHektar: 2,
        jumlahPokok: 200,
        tahunTanam: 2020,
      ),
    );
    await database.perawatanDao.simpanAktivitas(
      aktivitas: AktivitasPerawatanCompanion.insert(
        blokId: blokId,
        kategori: 'PEMUPUKAN',
        tanggal: DateTime(2026, 11, 20),
        biayaTenagaKerja: 100000,
        totalBiayaMaterial: 0,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Perawatan').last);
    await tester.pumpAndSettle();

    expect(find.text('Riwayat'), findsOneWidget);
    expect(find.text('Jadwal'), findsOneWidget);

    // Edit histori perawatan dari sheet detail
    await tester.tap(find.text('Pemupukan').first);
    await tester.pumpAndSettle();
    expect(find.text('Edit Aktivitas'), findsOneWidget);

    await tester.tap(find.text('Edit Aktivitas'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Perawatan'), findsOneWidget);
    expect(find.text('Simpan Perubahan'), findsOneWidget);

    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();
    expect(find.text('Perubahan perawatan berhasil disimpan'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Perawatan'), findsWidgets);

    // Beralih ke sub-tab Jadwal & uji CRUD jadwal (tambah, edit, hapus)
    await tester.tap(find.text('Jadwal'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada jadwal perawatan'), findsOneWidget);

    await tester.tap(find.text('Tambah Jadwal').last);
    await tester.pumpAndSettle();
    expect(find.text('Simpan Jadwal'), findsOneWidget);

    // Pilih blok melalui frosted picker sheet
    await tester.tap(find.text('Pilih blok'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blok Uji').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Jadwal'));
    await tester.pumpAndSettle();
    expect(find.text('1 jadwal aktif'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Buka sheet detail jadwal lalu edit
    await tester.tap(find.text('Blok Uji • Tiap 120 hari'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Jadwal'), findsOneWidget);

    await tester.tap(find.text('Edit Jadwal'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('90 hari'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('90 hari'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();
    expect(find.text('Blok Uji • Tiap 90 hari'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Buka sheet detail jadwal lalu hapus
    await tester.tap(find.text('Blok Uji • Tiap 90 hari'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus').last);
    await tester.pumpAndSettle();
    expect(find.text('Belum ada jadwal perawatan'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('CRUD riwayat panen di tab Panen', (tester) async {
    await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Sawit A',
        luasHektar: 3,
        jumlahPokok: 300,
        tahunTanam: 2019,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Panen').last);
    await tester.pumpAndSettle();
    expect(find.text('Belum ada catatan panen'), findsOneWidget);

    // Tambah catatan panen
    await tester.tap(find.text('Catat Panen').last);
    await tester.pumpAndSettle();
    expect(find.text('Simpan Panen'), findsOneWidget);

    await tester.tap(find.text('Pilih blok'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blok Sawit A').last);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Jumlah janjang'),
      '40',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Berat Nett 1'),
      '800',
    );
    await tester.ensureVisible(find.text('5%'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('5%'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Harga TBS'),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Harga TBS'),
      '2500',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Biaya panen'),
      '250',
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Total biaya panen: Rp 200.000 (800 kg × Rp 250/kg)'),
      findsOneWidget,
    );

    // Tambah potongan lain setelah grading (kg) dan setelah Nett 2 (Rp)
    await tester.ensureVisible(find.text('+ Potongan Air'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+ Potongan Air'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Nilai potongan').last,
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nilai potongan').last,
      '20',
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('+ Uang Timbang'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+ Uang Timbang'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Nilai potongan').last,
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nilai potongan').last,
      '50000',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Panen'));
    await tester.pumpAndSettle();
    expect(
      find.text('Nett 1 800 kg • 40 janjang • BJR 20 kg'),
      findsOneWidget,
    );
    expect(
      find.text('2 potongan lain: Potongan Air, Uang Timbang'),
      findsOneWidget,
    );
    expect(find.text('740 kg'), findsOneWidget);
    expect(find.text('Rp 200.000'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Cek rincian potongan dan tarif biaya panen per kg di sheet detail
    await tester.tap(find.text('Nett 1 800 kg • 40 janjang • BJR 20 kg'));
    await tester.pumpAndSettle();
    expect(find.text('Rp 200.000 (Rp 250/kg)'), findsOneWidget);
    expect(find.text('Rincian Potongan Lain'), findsOneWidget);
    expect(find.text('Potongan Air'), findsOneWidget);
    expect(find.text('Uang Timbang'), findsOneWidget);
    await tester.ensureVisible(find.text('Edit Catatan Panen'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Catatan Panen'), findsOneWidget);

    await tester.tap(find.text('Edit Catatan Panen'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Panen'), findsOneWidget);
    expect(find.text('Simpan Perubahan'), findsOneWidget);
    expect(find.byTooltip('Hapus potongan'), findsNWidgets(2));

    // Hapus kedua potongan lain saat edit
    await tester.ensureVisible(find.byTooltip('Hapus potongan').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus potongan').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Hapus potongan').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus potongan').last);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hapus potongan'), findsNothing);

    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Berat Nett 1'),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Berat Nett 1'),
      '1000',
    );
    await tester.ensureVisible(find.text('0%'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('0%'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Harga TBS'),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Harga TBS'),
      '3000',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Total (Rp)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Per kg (Nett 1)'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();
    expect(find.text('Perubahan panen berhasil disimpan'), findsOneWidget);
    expect(
      find.text('Nett 1 1.000 kg • 40 janjang • BJR 25 kg'),
      findsOneWidget,
    );
    expect(find.text('Rp 250.000'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Hapus catatan panen dari sheet detail
    await tester.tap(find.text('Nett 1 1.000 kg • 40 janjang • BJR 25 kg'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus Catatan Panen'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus').last);
    await tester.pumpAndSettle();
    expect(find.text('Belum ada catatan panen'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('panen gabungan dua blok di tab Panen', (tester) async {
    await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok A',
        luasHektar: 2,
        jumlahPokok: 250,
        tahunTanam: 2019,
      ),
    );
    await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok B',
        luasHektar: 3,
        jumlahPokok: 350,
        tahunTanam: 2020,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Panen').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Catat Panen').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gabungan Blok'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Blok A (2 ha)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blok B (3 ha)'));
    await tester.pumpAndSettle();
    expect(find.text('2 blok dipilih • Total 5 ha'), findsOneWidget);

    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Jumlah janjang'),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Jumlah janjang'),
      '60',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Berat Nett 1'),
      '1200',
    );
    await tester.ensureVisible(
      find.widgetWithText(TextFormField, 'Harga TBS'),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Harga TBS'),
      '2500',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Panen'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Blok A + Blok B'), findsOneWidget);
    expect(find.text('Gabungan'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Blok A + Blok B'));
    await tester.pumpAndSettle();
    expect(find.text('Panen Gabungan (2 Blok)'), findsOneWidget);
    expect(find.text('Blok A, Blok B'), findsOneWidget);

    await tester.ensureVisible(find.text('Edit Catatan Panen'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit Catatan Panen'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Panen'), findsOneWidget);
    expect(find.text('2 blok dipilih • Total 5 ha'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('rotasi panen dan biaya transport total lintas blok di tab Panen', (
    tester,
  ) async {
    final blokA = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok A',
        luasHektar: 2,
        jumlahPokok: 250,
        tahunTanam: 2019,
      ),
    );
    final blokB = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok B',
        luasHektar: 3,
        jumlahPokok: 350,
        tahunTanam: 2020,
      ),
    );
    await database.panenDao.simpanPanen(
      LogPanenCompanion.insert(
        blokId: blokA,
        tanggal: DateTime(2026, 12, 1),
        jumlahJanjang: 50,
        beratKg: 1000,
        hargaPerKg: 2500,
        biayaPanen: 100000,
      ),
      const [],
    );
    await database.panenDao.simpanPanen(
      LogPanenCompanion.insert(
        blokId: blokB,
        tanggal: DateTime(2026, 12, 3),
        jumlahJanjang: 25,
        beratKg: 500,
        hargaPerKg: 2500,
        biayaPanen: 50000,
      ),
      const [],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Panen').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rotasi'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada rotasi panen'), findsOneWidget);

    await tester.tap(find.text('Buat Rotasi').last);
    await tester.pumpAndSettle();
    expect(find.text('Buat Rotasi Panen'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama rotasi'),
      'Rotasi Des 1',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Biaya transport total'),
      '500000',
    );

    await tester.ensureVisible(find.textContaining('Blok A •'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Blok A •'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.textContaining('Blok B •'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Blok B •'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Rotasi'));
    await tester.pumpAndSettle();

    expect(find.text('Rotasi Des 1'), findsOneWidget);
    expect(find.text('2 panen'), findsOneWidget);
    expect(find.textContaining('Blok A + Blok B'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rotasi Des 1'));
    await tester.pumpAndSettle();
    expect(find.text('Biaya transport total rotasi'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Edit Rotasi & Transport'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    expect(find.text('Edit Rotasi & Transport'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('CRUD catatan bebas di tab Catatan', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip('Catatan cepat'), findsOneWidget);

    await tester.tap(find.text('Catatan').last);
    await tester.pumpAndSettle();
    expect(find.text('Belum ada catatan'), findsOneWidget);

    // Tambah catatan baru
    await tester.tap(find.text('Tulis Catatan').last);
    await tester.pumpAndSettle();
    expect(find.text('Simpan Catatan'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Judul (opsional)'),
      'Cek Parit',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Isi catatan'),
      'Parit blok A perlu dibersihkan besok',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan Catatan'));
    await tester.pumpAndSettle();

    expect(find.text('Cek Parit'), findsOneWidget);
    expect(find.text('Parit blok A perlu dibersihkan besok'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Sematkan catatan
    await tester.tap(find.byTooltip('Sematkan'));
    await tester.pumpAndSettle();
    expect(find.text('Disematkan'), findsOneWidget);

    // Edit catatan
    await tester.tap(find.text('Cek Parit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Catatan'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Judul (opsional)'),
      'Cek Parit Selesai',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();
    expect(find.text('Cek Parit Selesai'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Hapus catatan
    await tester.tap(find.byTooltip('Hapus catatan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus').last);
    await tester.pumpAndSettle();
    expect(find.text('Belum ada catatan'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('CRUD catatan tabungan terpisah di tab Catatan', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Catatan').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tabungan'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada catatan tabungan'), findsOneWidget);

    // Tambah setor tabungan
    await tester.tap(find.text('Catat Tabungan').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nominal'),
      '500000',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Keterangan (opsional)'),
      'Sisihan panen',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan Tabungan'));
    await tester.pumpAndSettle();

    expect(find.text('Sisihan panen'), findsOneWidget);
    expect(find.text('Rp 500.000'), findsWidgets);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Tambah tarik tabungan
    await tester.tap(find.text('Catat Tabungan').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tarik (-)'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nominal'),
      '150000',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Keterangan (opsional)'),
      'Beli alat',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan Tabungan'));
    await tester.pumpAndSettle();

    expect(find.text('Beli alat'), findsOneWidget);
    expect(find.text('Rp 350.000'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Edit setor tabungan
    await tester.tap(find.text('Sisihan panen'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nominal'),
      '600000',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();
    expect(find.text('Rp 450.000'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Pastikan dashboard penghasilan tidak terpengaruh
    await tester.tap(find.text('Dashboard').last);
    await tester.pumpAndSettle();
    expect(find.text('Rp 0'), findsWidgets);

    // Kembali ke Tabungan dan hapus salah satu catatan
    await tester.tap(find.text('Catatan').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tabungan'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Hapus tabungan').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus tabungan').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus').last);
    await tester.pumpAndSettle();

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('sembunyikan dan tampilkan nominal penghasilan lintas tab', (
    tester,
  ) async {
    final now = DateTime.now();
    final blokId = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Privasi',
        luasHektar: 2,
        jumlahPokok: 200,
        tahunTanam: 2020,
      ),
    );
    await database.panenDao.simpanPanen(
      LogPanenCompanion.insert(
        blokId: blokId,
        tanggal: DateTime(now.year, now.month, 1),
        jumlahJanjang: 50,
        beratKg: 1000,
        hargaPerKg: 3000,
        biayaPanen: 0,
      ),
      const [],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Nominal tampil di awal
    expect(find.text('Rp 3.000.000'), findsWidgets);

    // Scroll Dashboard ke bawah -> top bar tetap mengambang dan tombol tetap terlihat
    await tester.drag(find.byType(ListView).first, const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(find.text('Sawitku'), findsOneWidget);
    expect(find.byTooltip('Sembunyikan nominal'), findsOneWidget);

    // Tekan tombol sembunyikan nominal di Dashboard
    await tester.tap(find.byTooltip('Sembunyikan nominal'));
    await tester.pumpAndSettle();
    expect(find.text('Rp 3.000.000'), findsNothing);
    expect(find.text('Rp ••••••'), findsWidgets);
    expect(
      await database.getPengaturan('sembunyikan_nominal'),
      'true',
    );

    // Berpindah ke tab Panen -> status tersembunyi tetap aktif
    await tester.tap(find.text('Panen').last);
    await tester.pumpAndSettle();
    expect(find.text('Rp 3.000.000'), findsNothing);
    expect(find.text('Rp ••••••'), findsWidgets);

    // Tampilkan kembali nominal dari tab Panen
    await tester.tap(find.byTooltip('Tampilkan nominal'));
    await tester.pumpAndSettle();
    expect(find.text('Rp 3.000.000'), findsWidgets);
    expect(
      await database.getPengaturan('sembunyikan_nominal'),
      'false',
    );

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
