// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catatan_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(catatanList)
final catatanListProvider = CatatanListProvider._();

final class CatatanListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CatatanItem>>,
          List<CatatanItem>,
          Stream<List<CatatanItem>>
        >
    with
        $FutureModifier<List<CatatanItem>>,
        $StreamProvider<List<CatatanItem>> {
  CatatanListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'catatanListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$catatanListHash();

  @$internal
  @override
  $StreamProviderElement<List<CatatanItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CatatanItem>> create(Ref ref) {
    return catatanList(ref);
  }
}

String _$catatanListHash() => r'644fddc2aa2a896a6efe6eb3d7201da9db4497d5';
