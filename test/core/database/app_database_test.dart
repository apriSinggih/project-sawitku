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
}
