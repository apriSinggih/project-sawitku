import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:sawitku/core/database/app_database.dart';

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

    final panenId = await database.panenDao.insertPanen(
      LogPanenCompanion.insert(
        blokId: blockId,
        tanggal: DateTime(2026, 11, 1),
        jumlahJanjang: 50,
        beratKg: 1000,
        hargaPerKg: 2500,
        biayaPanen: 200000,
      ),
    );

    final updated = await database.panenDao.updatePanen(
      LogPanenData(
        id: panenId,
        blokId: blockId,
        tanggal: DateTime(2026, 11, 2),
        jumlahJanjang: 60,
        beratKg: 1320,
        hargaPerKg: 2800,
        biayaPanen: 250000,
      ),
    );
    expect(updated, isTrue);

    final rows = await database.select(database.logPanen).get();
    expect(rows, hasLength(1));
    expect(rows.single.jumlahJanjang, 60);
    expect(rows.single.beratKg, 1320);
    expect(rows.single.hargaPerKg, 2800);
    expect(rows.single.biayaPanen, 250000);

    await database.panenDao.deletePanen(panenId);
    expect(await database.select(database.logPanen).get(), isEmpty);
  });
}
