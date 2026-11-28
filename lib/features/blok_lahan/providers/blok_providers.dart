import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';

part 'blok_providers.g.dart';

@riverpod
Stream<List<BlokKebun>> daftarBlok(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .blokLahanDao
      .watchAll()
      .map((rows) => rows.map(BlokKebun.fromRow).toList());
}

@riverpod
Stream<BlokKebun?> blokById(Ref ref, int id) {
  return ref
      .watch(appDatabaseProvider)
      .blokLahanDao
      .watchById(id)
      .map((row) => row == null ? null : BlokKebun.fromRow(row));
}
