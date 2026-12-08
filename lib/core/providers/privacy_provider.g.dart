// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SembunyikanNominal)
final sembunyikanNominalProvider = SembunyikanNominalProvider._();

final class SembunyikanNominalProvider
    extends $NotifierProvider<SembunyikanNominal, bool> {
  SembunyikanNominalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sembunyikanNominalProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sembunyikanNominalHash();

  @$internal
  @override
  SembunyikanNominal create() => SembunyikanNominal();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$sembunyikanNominalHash() =>
    r'b3fa04b2b9aa19a12cad26bebd938928b43601e1';

abstract class _$SembunyikanNominal extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
