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
