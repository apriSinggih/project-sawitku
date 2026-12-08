import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:sawitku/core/database/app_database.dart';
import 'package:sawitku/core/models/domain_models.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting();
  });

  tearDown(() async {
    await database.close();
  });

  test('deleting a block cascades to its dependent records', () async {
    final blockId = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok A1',
        luasHektar: 2,
        jumlahPokok: 250,
        tahunTanam: 2020,
      ),
    );
    final activityId = await database.perawatanDao.insertAktivitas(
      AktivitasPerawatanCompanion.insert(
        blokId: blockId,
        kategori: 'PEMUPUKAN',
        tanggal: DateTime(2026, 1, 1),
        biayaTenagaKerja: 100000,
        totalBiayaMaterial: 200000,
      ),
    );
    await database
        .into(database.detailMaterial)
        .insert(
          DetailMaterialCompanion.insert(
            aktivitasId: activityId,
            namaBahan: 'NPK',
            jumlahTotal: 50,
            satuan: 'Kg',
            hargaSatuan: 10000,
          ),
        );
    await database
        .into(database.jadwalRotasi)
        .insert(
          JadwalRotasiCompanion.insert(
            blokId: blockId,
            kategori: 'PEMUPUKAN',
            intervalHari: 120,
            tanggalTerakhir: DateTime(2026, 1, 1),
            tanggalBerikutnya: DateTime(2026, 5, 1),
          ),
        );
    await database
        .into(database.logPanen)
        .insert(
          LogPanenCompanion.insert(
            blokId: blockId,
            tanggal: DateTime(2026, 1, 1),
            jumlahJanjang: 10,
            beratKg: 200,
            hargaPerKg: 3000,
            biayaPanen: 50000,
          ),
        );

    await database.blokLahanDao.deleteBlok(blockId);

    expect(await database.select(database.aktivitasPerawatan).get(), isEmpty);
    expect(await database.select(database.detailMaterial).get(), isEmpty);
    expect(await database.select(database.jadwalRotasi).get(), isEmpty);
    expect(await database.select(database.logPanen).get(), isEmpty);
  });

  test('perbaruiAktivitas replaces materials and updates header', () async {
    final blockId = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok B1',
        luasHektar: 3,
        jumlahPokok: 300,
        tahunTanam: 2019,
      ),
    );
    final activityId = await database.perawatanDao.simpanAktivitas(
      aktivitas: AktivitasPerawatanCompanion.insert(
        blokId: blockId,
        kategori: 'PEMUPUKAN',
        tanggal: DateTime(2026, 10, 1),
        biayaTenagaKerja: 150000,
        totalBiayaMaterial: 500000,
        catatan: const Value('Catatan awal'),
      ),
      materials: [
        DetailMaterialCompanion.insert(
          aktivitasId: 0,
          namaBahan: 'NPK',
          dosisPerPokok: const Value(1.5),
          jumlahTotal: 450,
          satuan: 'Kg',
          hargaSatuan: 1000,
        ),
      ],
    );

    await database.perawatanDao.perbaruiAktivitas(
      aktivitas: AktivitasPerawatanData(
        id: activityId,
        blokId: blockId,
        kategori: 'SEMPROT_GULMA',
        tanggal: DateTime(2026, 10, 2),
        biayaTenagaKerja: 200000,
        totalBiayaMaterial: 120000,
        catatan: 'Catatan baru',
      ),
      materials: [
        DetailMaterialCompanion.insert(
          aktivitasId: 0,
          namaBahan: 'Glifosat',
          jumlahTotal: 4,
          satuan: 'Liter',
          hargaSatuan: 30000,
        ),
      ],
      jadwal: JadwalRotasiCompanion.insert(
        blokId: blockId,
        kategori: 'SEMPROT_GULMA',
        intervalHari: 90,
        tanggalTerakhir: DateTime(2026, 10, 2),
        tanggalBerikutnya: DateTime(2026, 12, 31),
      ),
    );

    final rows = await database.select(database.aktivitasPerawatan).get();
    expect(rows, hasLength(1));
    expect(rows.single.kategori, 'SEMPROT_GULMA');
    expect(rows.single.biayaTenagaKerja, 200000);
    expect(rows.single.totalBiayaMaterial, 120000);
    expect(rows.single.catatan, 'Catatan baru');

    final materials = await database.perawatanDao.getMaterialUntukAktivitas(
      activityId,
    );
    expect(materials, hasLength(1));
    expect(materials.single.namaBahan, 'Glifosat');
    expect(materials.single.satuan, 'Liter');

    final schedules = await database.select(database.jadwalRotasi).get();
    expect(schedules, hasLength(1));
    expect(schedules.single.intervalHari, 90);
  });

  test(
    'simpanAtauPerbaruiJadwal supports create, update, deduplication, and delete',
    () async {
      final blockId = await database.blokLahanDao.insertBlok(
        BlokLahanCompanion.insert(
          namaBlok: 'Blok C1',
          luasHektar: 2,
          jumlahPokok: 200,
          tahunTanam: 2021,
        ),
      );

      final id1 = await database.perawatanDao.simpanAtauPerbaruiJadwal(
        blokId: blockId,
        kategori: 'PEMUPUKAN',
        intervalHari: 120,
        tanggalTerakhir: DateTime(2026, 1, 1),
      );
      final id2 = await database.perawatanDao.simpanAtauPerbaruiJadwal(
        blokId: blockId,
        kategori: 'PRUNING',
        intervalHari: 180,
        tanggalTerakhir: DateTime(2026, 1, 1),
      );
      expect(await database.select(database.jadwalRotasi).get(), hasLength(2));

      // Mengubah jadwal PRUNING menjadi PEMUPUKAN harus menggabungkan duplikat
      await database.perawatanDao.simpanAtauPerbaruiJadwal(
        id: id2,
        blokId: blockId,
        kategori: 'PEMUPUKAN',
        intervalHari: 90,
        tanggalTerakhir: DateTime(2026, 2, 1),
      );

      final remaining = await database.select(database.jadwalRotasi).get();
      expect(remaining, hasLength(1));
      expect(remaining.single.id, id2);
      expect(remaining.single.id, isNot(id1));
      expect(remaining.single.intervalHari, 90);
      expect(remaining.single.tanggalBerikutnya, DateTime(2026, 5, 2));

      await database.perawatanDao.deleteJadwal(id2);
      expect(await database.select(database.jadwalRotasi).get(), isEmpty);
    },
  );

  test('panenDao supports insert, update, and delete', () async {
    final blockId = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok D1',
        luasHektar: 4,
        jumlahPokok: 400,
        tahunTanam: 2018,
      ),
    );

    final panenDefaultId = await database.panenDao.insertPanen(
      LogPanenCompanion.insert(
        blokId: blockId,
        tanggal: DateTime(2026, 10, 30),
        jumlahJanjang: 20,
        beratKg: 400,
        hargaPerKg: 2500,
        biayaPanen: 50000,
      ),
    );
    final defaultRow = await (database.select(
      database.logPanen,
    )..where((row) => row.id.equals(panenDefaultId))).getSingle();
    expect(defaultRow.gradingPersen, 0.0);
    await database.panenDao.deletePanen(panenDefaultId);

    final panenId = await database.panenDao.insertPanen(
      LogPanenCompanion.insert(
        blokId: blockId,
        tanggal: DateTime(2026, 11, 1),
        jumlahJanjang: 50,
        beratKg: 1000,
        gradingPersen: const Value(5.0),
        hargaPerKg: 2500,
        biayaPanen: 200000,
        biayaPanenPerKg: const Value(200),
      ),
    );

    final insertedRow = await (database.select(
      database.logPanen,
    )..where((row) => row.id.equals(panenId))).getSingle();
    expect(insertedRow.gradingPersen, 5.0);
    expect(insertedRow.biayaPanenPerKg, 200);

    final updated = await database.panenDao.updatePanen(
      LogPanenData(
        id: panenId,
        blokId: blockId,
        tanggal: DateTime(2026, 11, 2),
        jumlahJanjang: 60,
        beratKg: 1320,
        gradingPersen: 3.5,
        hargaPerKg: 2800,
        biayaPanen: 250000,
        biayaPanenPerKg: null,
      ),
    );
    expect(updated, isTrue);

    final rows = await database.select(database.logPanen).get();
    expect(rows, hasLength(1));
    expect(rows.single.jumlahJanjang, 60);
    expect(rows.single.beratKg, 1320);
    expect(rows.single.gradingPersen, 3.5);
    expect(rows.single.hargaPerKg, 2800);
    expect(rows.single.biayaPanen, 250000);
    expect(rows.single.biayaPanenPerKg, isNull);

    await database.panenDao.deletePanen(panenId);
    expect(await database.select(database.logPanen).get(), isEmpty);
  });

  test('panenDao simpanPanen, perbaruiPanen, dan cascade potongan', () async {
    final blockId = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok D2',
        luasHektar: 3.5,
        jumlahPokok: 350,
        tahunTanam: 2019,
      ),
    );

    final panenId = await database.panenDao.simpanPanen(
      LogPanenCompanion.insert(
        blokId: blockId,
        tanggal: DateTime(2026, 11, 5),
        jumlahJanjang: 45,
        beratKg: 900,
        gradingPersen: const Value(5),
        hargaPerKg: 2600,
        biayaPanen: 150000,
      ),
      [
        PotonganPanenCompanion.insert(
          panenId: 0,
          nama: 'Potongan Air',
          jenis: 'KG',
          nilai: 25,
        ),
        PotonganPanenCompanion.insert(
          panenId: 0,
          nama: 'Uang Timbang',
          jenis: 'RUPIAH',
          nilai: 40000,
        ),
      ],
    );

    final listAwal = await database.panenDao.watchPanenRingkas().first;
    expect(listAwal, hasLength(1));
    expect(listAwal.single.potongan, hasLength(2));
    expect(
      listAwal.single.potongan.map((item) => item.nama),
      containsAll(['Potongan Air', 'Uang Timbang']),
    );
    expect(
      await database.panenDao.getPotonganUntukPanen(panenId),
      hasLength(2),
    );

    await database.panenDao.perbaruiPanen(
      LogPanenData(
        id: panenId,
        blokId: blockId,
        tanggal: DateTime(2026, 11, 6),
        jumlahJanjang: 48,
        beratKg: 960,
        gradingPersen: 4,
        hargaPerKg: 2700,
        biayaPanen: 160000,
      ),
      [
        PotonganPanenCompanion.insert(
          panenId: 0,
          nama: 'Sampah / Kotoran',
          jenis: 'PERSEN',
          nilai: 2,
        ),
      ],
    );

    final listEdit = await database.panenDao.watchPanenRingkas().first;
    expect(listEdit, hasLength(1));
    expect(listEdit.single.panen.beratKg, 960);
    expect(listEdit.single.potongan, hasLength(1));
    expect(listEdit.single.potongan.single.nama, 'Sampah / Kotoran');
    expect(listEdit.single.potongan.single.jenis, 'PERSEN');
    expect(listEdit.single.potongan.single.nilai, 2);

    await database.panenDao.deletePanen(panenId);
    expect(await database.select(database.logPanen).get(), isEmpty);
    expect(await database.select(database.potonganPanen).get(), isEmpty);
  });

  test('panenDao supports combined multi-block harvest and safe block deletion', () async {
    final blokA = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Alpha',
        luasHektar: 2,
        jumlahPokok: 200,
        tahunTanam: 2018,
      ),
    );
    final blokB = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Beta',
        luasHektar: 3,
        jumlahPokok: 300,
        tahunTanam: 2019,
      ),
    );
    final blokC = await database.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Gamma',
        luasHektar: 4,
        jumlahPokok: 400,
        tahunTanam: 2020,
      ),
    );

    final panenId = await database.panenDao.simpanPanen(
      LogPanenCompanion.insert(
        blokId: blokA,
        tanggal: DateTime(2026, 11, 10),
        jumlahJanjang: 70,
        beratKg: 1400,
        gradingPersen: const Value(5),
        hargaPerKg: 2600,
        biayaPanen: 200000,
      ),
      [
        PotonganPanenCompanion.insert(
          panenId: 0,
          nama: 'Potongan Air',
          jenis: 'KG',
          nilai: 20,
        ),
      ],
      blokIds: [blokA, blokB],
    );

    final all = await database.panenDao.watchPanenRingkas().first;
    expect(all, hasLength(1));
    expect(all.single.blokList.map((b) => b.namaBlok), ['Blok Alpha', 'Blok Beta']);
    expect(all.single.potongan, hasLength(1));

    final untukB = await database.panenDao.watchPanenRingkasUntukBlok(blokB).first;
    expect(untukB, hasLength(1));
    expect(untukB.single.blokList.map((b) => b.id), containsAll([blokA, blokB]));

    final untukC = await database.panenDao.watchPanenRingkasUntukBlok(blokC).first;
    expect(untukC, isEmpty);

    // Update ke 3 blok
    await database.panenDao.perbaruiPanen(
      LogPanenData(
        id: panenId,
        blokId: blokA,
        tanggal: DateTime(2026, 11, 10),
        jumlahJanjang: 90,
        beratKg: 1800,
        gradingPersen: 5,
        hargaPerKg: 2600,
        biayaPanen: 220000,
      ),
      const [],
      blokIds: [blokA, blokB, blokC],
    );

    final updated = await database.panenDao.watchPanenRingkas().first;
    expect(updated, hasLength(1));
    expect(updated.single.blokList, hasLength(3));

    // Hapus primary blok (blokA) harus mempertahankan panen gabungan untuk blok tersisa
    await database.blokLahanDao.deleteBlok(blokA);

    final afterDeleteBlok = await database.panenDao.watchPanenRingkas().first;
    expect(afterDeleteBlok, hasLength(1));
    expect(
      afterDeleteBlok.single.blokList.map((b) => b.namaBlok),
      ['Blok Beta', 'Blok Gamma'],
    );
  });

  test(
    'panenDao supports rotasi panen with multi-block/date transport and safe deletion',
    () async {
      final blokA = await database.blokLahanDao.insertBlok(
        BlokLahanCompanion.insert(
          namaBlok: 'Blok R1',
          luasHektar: 2,
          jumlahPokok: 200,
          tahunTanam: 2019,
        ),
      );
      final blokB = await database.blokLahanDao.insertBlok(
        BlokLahanCompanion.insert(
          namaBlok: 'Blok R2',
          luasHektar: 3,
          jumlahPokok: 300,
          tahunTanam: 2020,
        ),
      );

      final panen1 = await database.panenDao.simpanPanen(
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
      final panen2 = await database.panenDao.simpanPanen(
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

      final rotasiId = await database.panenDao.simpanRotasiPanen(
        RotasiPanenCompanion.insert(
          nama: 'Rotasi Des 1',
          tanggalMulai: DateTime(2026, 12, 1),
          biayaTransport: const Value(450000),
        ),
        panenIds: [panen1, panen2],
      );

      final rotasiRows = await database.panenDao.watchRotasiPanen().first;
      expect(rotasiRows, hasLength(1));
      expect(rotasiRows.single.biayaTransport, 450000);

      final ringkas = await database.panenDao.watchPanenRingkas().first;
      expect(ringkas, hasLength(2));
      expect(ringkas.every((row) => row.rotasi?.id == rotasiId), isTrue);

      await database.panenDao.perbaruiRotasiPanen(
        RotasiPanenData(
          id: rotasiId,
          nama: 'Rotasi Des 1 Rev',
          tanggalMulai: DateTime(2026, 12, 1),
          tanggalSelesai: DateTime(2026, 12, 3),
          biayaTransport: 500000,
          catatan: 'Truk 2 rit',
        ),
        panenIds: [panen1],
      );

      final afterUpdate = await database.panenDao.watchPanenRingkas().first;
      final row1 = afterUpdate.firstWhere((row) => row.panen.id == panen1);
      final row2 = afterUpdate.firstWhere((row) => row.panen.id == panen2);
      expect(row1.rotasi?.nama, 'Rotasi Des 1 Rev');
      expect(row2.rotasi, isNull);

      await database.panenDao.deleteRotasiPanen(rotasiId);
      expect(await database.panenDao.watchRotasiPanen().first, isEmpty);

      final afterDelete = await database.panenDao.watchPanenRingkas().first;
      expect(afterDelete, hasLength(2));
      expect(afterDelete.every((row) => row.rotasi == null), isTrue);
    },
  );

  test(
    'catatanDao supports insert, update, pin ordering, delete, and block setNull',
    () async {
      final blokId = await database.blokLahanDao.insertBlok(
        BlokLahanCompanion.insert(
          namaBlok: 'Blok Memo',
          luasHektar: 2,
          jumlahPokok: 200,
          tahunTanam: 2020,
        ),
      );

      final id1 = await database.catatanDao.insertCatatan(
        CatatanBebasCompanion.insert(
          judul: const Value('Catatan Pertama'),
          isi: 'Stok pupuk NPK menipis',
          blokId: Value(blokId),
          createdAt: Value(DateTime(2026, 12, 1)),
          updatedAt: Value(DateTime(2026, 12, 1)),
        ),
      );
      final id2 = await database.catatanDao.insertCatatan(
        CatatanBebasCompanion.insert(
          judul: const Value('Catatan Kedua'),
          isi: 'Kontak sopir truk: Pak Budi',
          createdAt: Value(DateTime(2026, 12, 2)),
          updatedAt: Value(DateTime(2026, 12, 2)),
        ),
      );

      var list = await database.catatanDao.watchAll().first;
      expect(list.map((e) => e.catatan.id), [id2, id1]);

      await database.catatanDao.toggleSematkan(id1, true);
      list = await database.catatanDao.watchAll().first;
      expect(list.map((e) => e.catatan.id), [id1, id2]);
      expect(list.first.blok?.namaBlok, 'Blok Memo');

      final row1 = list.first.catatan;
      await database.catatanDao.updateCatatan(
        row1.copyWith(
          judul: 'Catatan Pertama (Revisi)',
          isi: 'Pupuk sudah dipesan',
          updatedAt: DateTime(2026, 12, 3),
        ),
      );

      await database.blokLahanDao.deleteBlok(blokId);
      list = await database.catatanDao.watchAll().first;
      expect(list, hasLength(2));
      final updatedRow1 = list.firstWhere((e) => e.catatan.id == id1);
      expect(updatedRow1.catatan.judul, 'Catatan Pertama (Revisi)');
      expect(updatedRow1.catatan.blokId, isNull);
      expect(updatedRow1.blok, isNull);

      await database.catatanDao.deleteCatatan(id1);
      await database.catatanDao.deleteCatatan(id2);
      expect(await database.catatanDao.watchAll().first, isEmpty);
    },
  );

  test(
    'catatanDao supports tabungan CRUD and saldo calculation independently',
    () async {
      final id1 = await database.catatanDao.insertTabungan(
        CatatanTabunganCompanion.insert(
          jenis: 'SETOR',
          nominal: 500000,
          tanggal: DateTime(2026, 12, 1),
          keterangan: const Value('Sisihan panen'),
        ),
      );
      final id2 = await database.catatanDao.insertTabungan(
        CatatanTabunganCompanion.insert(
          jenis: 'TARIK',
          nominal: 150000,
          tanggal: DateTime(2026, 12, 2),
          keterangan: const Value('Beli alat'),
        ),
      );

      var rows = await database.catatanDao.watchTabungan().first;
      expect(rows.map((e) => e.id), [id2, id1]);

      var ringkasan = RingkasanTabungan.hitung(
        rows.map(TabunganItem.fromRow).toList(),
      );
      expect(ringkasan.totalSetor, 500000);
      expect(ringkasan.totalTarik, 150000);
      expect(ringkasan.saldo, 350000);

      final row1 = rows.firstWhere((e) => e.id == id1);
      await database.catatanDao.updateTabungan(
        row1.copyWith(nominal: 600000, keterangan: 'Sisihan panen revisi'),
      );

      rows = await database.catatanDao.watchTabungan().first;
      ringkasan = RingkasanTabungan.hitung(
        rows.map(TabunganItem.fromRow).toList(),
      );
      expect(ringkasan.totalSetor, 600000);
      expect(ringkasan.saldo, 450000);
      expect(await database.select(database.logPanen).get(), isEmpty);

      await database.catatanDao.deleteTabungan(id1);
      await database.catatanDao.deleteTabungan(id2);
      expect(await database.catatanDao.watchTabungan().first, isEmpty);
    },
  );

  test('pengaturanAplikasi persists and updates key-value settings', () async {
    expect(await database.getPengaturan('sembunyikan_nominal'), isNull);

    await database.setPengaturan('sembunyikan_nominal', 'true');
    expect(await database.getPengaturan('sembunyikan_nominal'), 'true');

    await database.setPengaturan('sembunyikan_nominal', 'false');
    expect(await database.getPengaturan('sembunyikan_nominal'), 'false');
  });
}
