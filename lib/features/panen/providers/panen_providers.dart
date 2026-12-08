import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';

part 'panen_providers.g.dart';

@riverpod
Stream<List<CatatanPanen>> panenList(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .panenDao
      .watchPanenRingkas()
      .map((rows) => rows.map(CatatanPanen.fromRingkas).toList());
}

@riverpod
Stream<List<CatatanPanen>> panenUntukBlok(Ref ref, int blokId) {
  return ref
      .watch(appDatabaseProvider)
      .panenDao
      .watchPanenRingkasUntukBlok(blokId)
      .map((rows) => rows.map(CatatanPanen.fromRingkas).toList());
}

@riverpod
Stream<List<RotasiPanenItem>> rotasiPanenRaw(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .panenDao
      .watchRotasiPanen()
      .map((rows) => rows.map(RotasiPanenItem.fromData).toList());
}

@riverpod
Future<List<RotasiPanenItem>> rotasiPanenList(Ref ref) async {
  final rawAsync = ref.watch(rotasiPanenRawProvider);
  final panenAsync = ref.watch(panenListProvider);

  final rawFuture = ref.watch(rotasiPanenRawProvider.future);
  final panenFuture = ref.watch(panenListProvider.future);

  final rawList = rawAsync.value ?? await rawFuture;
  final panenList = panenAsync.value ?? await panenFuture;

  final byRotasi = <int, List<CatatanPanen>>{};
  for (final item in panenList) {
    final rotasiId = item.rotasiId;
    if (rotasiId != null) {
      byRotasi.putIfAbsent(rotasiId, () => <CatatanPanen>[]).add(item);
    }
  }

  return [
    for (final row in rawList)
      RotasiPanenItem(
        id: row.id,
        nama: row.nama,
        tanggalMulai: row.tanggalMulai,
        tanggalSelesai: row.tanggalSelesai,
        biayaTransport: row.biayaTransport,
        catatan: row.catatan,
        daftarPanen: byRotasi[row.id] ?? const [],
      ),
  ];
}
