// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blok_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(daftarBlok)
final daftarBlokProvider = DaftarBlokProvider._();

final class DaftarBlokProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BlokKebun>>,
          List<BlokKebun>,
          Stream<List<BlokKebun>>
        >
    with $FutureModifier<List<BlokKebun>>, $StreamProvider<List<BlokKebun>> {
  DaftarBlokProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'daftarBlokProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$daftarBlokHash();

  @$internal
  @override
  $StreamProviderElement<List<BlokKebun>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<BlokKebun>> create(Ref ref) {
    return daftarBlok(ref);
  }
}

String _$daftarBlokHash() => r'3b28b6b11fe6d70ff89d8e627c251530e1f29a0d';

@ProviderFor(blokById)
final blokByIdProvider = BlokByIdFamily._();

final class BlokByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<BlokKebun?>,
          BlokKebun?,
          Stream<BlokKebun?>
        >
    with $FutureModifier<BlokKebun?>, $StreamProvider<BlokKebun?> {
  BlokByIdProvider._({
    required BlokByIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'blokByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$blokByIdHash();

  @override
  String toString() {
    return r'blokByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<BlokKebun?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<BlokKebun?> create(Ref ref) {
    final argument = this.argument as int;
    return blokById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BlokByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$blokByIdHash() => r'2f658153864a8625934d56111ff4be3978c2332b';

final class BlokByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<BlokKebun?>, int> {
  BlokByIdFamily._()
    : super(
        retry: null,
        name: r'blokByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BlokByIdProvider call(int id) => BlokByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'blokByIdProvider';
}
