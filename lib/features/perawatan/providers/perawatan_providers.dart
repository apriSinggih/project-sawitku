import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';

part 'perawatan_providers.g.dart';

@riverpod
Stream<List<Aktivitas>> aktivitasList(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .perawatanDao
      .watchAktivitasRingkas()
      .map((rows) => rows.map(Aktivitas.fromRingkas).toList());
}

@riverpod
Stream<List<Aktivitas>> aktivitasUntukBlok(Ref ref, int blokId) {
  return ref
      .watch(appDatabaseProvider)
      .perawatanDao
      .watchAktivitasRingkasUntukBlok(blokId)
      .map((rows) => rows.map(Aktivitas.fromRingkas).toList());
}

@riverpod
Stream<List<MaterialBahan>> materialUntukAktivitas(Ref ref, int aktivitasId) {
  return ref
      .watch(appDatabaseProvider)
      .perawatanDao
      .watchMaterialUntukAktivitas(aktivitasId)
      .map((rows) => rows.map(MaterialBahan.fromRow).toList());
}

@riverpod
Stream<List<JadwalPerawatan>> jadwalList(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .perawatanDao
      .watchJadwalRingkas()
      .map((rows) => rows.map(JadwalPerawatan.fromRingkas).toList());
}

@riverpod
Stream<List<JadwalPerawatan>> jadwalUntukBlok(Ref ref, int blokId) {
  return ref
      .watch(appDatabaseProvider)
      .perawatanDao
      .watchJadwalRingkasUntukBlok(blokId)
      .map((rows) => rows.map(JadwalPerawatan.fromRingkas).toList());
}
