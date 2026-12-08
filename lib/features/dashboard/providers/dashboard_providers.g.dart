// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DashboardFilter)
final dashboardFilterProvider = DashboardFilterProvider._();

final class DashboardFilterProvider
    extends $NotifierProvider<DashboardFilter, DashboardFilterState> {
  DashboardFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardFilterHash();

  @$internal
  @override
  DashboardFilter create() => DashboardFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardFilterState>(value),
    );
  }
}

String _$dashboardFilterHash() => r'5c1770a6b992b6858da56356601053c6b163b453';

abstract class _$DashboardFilter extends $Notifier<DashboardFilterState> {
  DashboardFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DashboardFilterState, DashboardFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DashboardFilterState, DashboardFilterState>,
              DashboardFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(dashboardData)
final dashboardDataProvider = DashboardDataProvider._();

final class DashboardDataProvider
    extends
        $FunctionalProvider<
          AsyncValue<DashboardData>,
          DashboardData,
          FutureOr<DashboardData>
        >
    with $FutureModifier<DashboardData>, $FutureProvider<DashboardData> {
  DashboardDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardDataHash();

  @$internal
  @override
  $FutureProviderElement<DashboardData> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DashboardData> create(Ref ref) {
    return dashboardData(ref);
  }
}

String _$dashboardDataHash() => r'1389c590cfd681009a49e2d6a25674eb60cd128e';
