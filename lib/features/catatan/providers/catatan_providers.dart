import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';

part 'catatan_providers.g.dart';

@riverpod
Stream<List<CatatanItem>> catatanList(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .catatanDao
      .watchAll()
      .map((rows) => rows.map(CatatanItem.fromRingkas).toList());
}

@riverpod
Stream<List<TabunganItem>> tabunganList(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .catatanDao
      .watchTabungan()
      .map((rows) => rows.map(TabunganItem.fromRow).toList());
}
