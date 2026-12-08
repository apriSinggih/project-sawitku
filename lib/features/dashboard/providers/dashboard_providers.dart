import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../panen/providers/panen_providers.dart';
import '../../perawatan/providers/perawatan_providers.dart';
import '../models/dashboard_data.dart';

part 'dashboard_providers.g.dart';

@Riverpod(keepAlive: true)
class DashboardFilter extends _$DashboardFilter {
  @override
  DashboardFilterState build() => const DashboardFilterState();

  void setPeriode(PeriodeFilter periode) {
    state = state.copyWith(periode: periode);
  }

  void setBlok(int? blokId) {
    state = blokId == null
        ? state.copyWith(hapusBlok: true)
        : state.copyWith(blokId: blokId);
  }
}

@riverpod
Future<DashboardData> dashboardData(Ref ref) async {
  final filter = ref.watch(dashboardFilterProvider);

  // Watch AsyncValue agar dashboard ikut diperbarui setiap kali stream Drift
  // mengirim data baru (bukan hanya nilai pertama).
  final aktivitasAsync = ref.watch(aktivitasListProvider);
  final panenAsync = ref.watch(panenListProvider);
  final rotasiAsync = ref.watch(rotasiPanenListProvider);
  final jadwalAsync = ref.watch(jadwalListProvider);

  final aktivitasFuture = ref.watch(aktivitasListProvider.future);
  final panenFuture = ref.watch(panenListProvider.future);
  final rotasiFuture = ref.watch(rotasiPanenListProvider.future);
  final jadwalFuture = ref.watch(jadwalListProvider.future);

  final aktivitas = aktivitasAsync.value ?? await aktivitasFuture;
  final panen = panenAsync.value ?? await panenFuture;
  final rotasi = rotasiAsync.value ?? await rotasiFuture;
  final jadwal = jadwalAsync.value ?? await jadwalFuture;

  return hitungDashboard(
    aktivitas: aktivitas,
    panen: panen,
    rotasiPanen: rotasi,
    jadwal: jadwal,
    filter: filter,
  );
}
