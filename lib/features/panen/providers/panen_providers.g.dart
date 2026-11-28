// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'panen_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(panenList)
final panenListProvider = PanenListProvider._();

final class PanenListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CatatanPanen>>,
          List<CatatanPanen>,
          Stream<List<CatatanPanen>>
        >
    with
        $FutureModifier<List<CatatanPanen>>,
        $StreamProvider<List<CatatanPanen>> {
  PanenListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'panenListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$panenListHash();

  @$internal
  @override
  $StreamProviderElement<List<CatatanPanen>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CatatanPanen>> create(Ref ref) {
    return panenList(ref);
  }
}

String _$panenListHash() => r'bbfb110eea3cdd4647b3612a1076dd63606a1bf4';

@ProviderFor(panenUntukBlok)
final panenUntukBlokProvider = PanenUntukBlokFamily._();

final class PanenUntukBlokProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CatatanPanen>>,
          List<CatatanPanen>,
          Stream<List<CatatanPanen>>
        >
    with
        $FutureModifier<List<CatatanPanen>>,
        $StreamProvider<List<CatatanPanen>> {
  PanenUntukBlokProvider._({
    required PanenUntukBlokFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'panenUntukBlokProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$panenUntukBlokHash();

  @override
  String toString() {
    return r'panenUntukBlokProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<CatatanPanen>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CatatanPanen>> create(Ref ref) {
    final argument = this.argument as int;
    return panenUntukBlok(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PanenUntukBlokProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$panenUntukBlokHash() => r'03dfe9ee3d274b3c75e93a4a05298abd360a42da';

final class PanenUntukBlokFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<CatatanPanen>>, int> {
  PanenUntukBlokFamily._()
    : super(
        retry: null,
        name: r'panenUntukBlokProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PanenUntukBlokProvider call(int blokId) =>
      PanenUntukBlokProvider._(argument: blokId, from: this);

  @override
  String toString() => r'panenUntukBlokProvider';
}
