// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perawatan_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(aktivitasList)
final aktivitasListProvider = AktivitasListProvider._();

final class AktivitasListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Aktivitas>>,
          List<Aktivitas>,
          Stream<List<Aktivitas>>
        >
    with $FutureModifier<List<Aktivitas>>, $StreamProvider<List<Aktivitas>> {
  AktivitasListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aktivitasListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aktivitasListHash();

  @$internal
  @override
  $StreamProviderElement<List<Aktivitas>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Aktivitas>> create(Ref ref) {
    return aktivitasList(ref);
  }
}

String _$aktivitasListHash() => r'8a55277f3296fbf7067efc84cc2bd9d08f3a06cb';

@ProviderFor(aktivitasUntukBlok)
final aktivitasUntukBlokProvider = AktivitasUntukBlokFamily._();

final class AktivitasUntukBlokProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Aktivitas>>,
          List<Aktivitas>,
          Stream<List<Aktivitas>>
        >
    with $FutureModifier<List<Aktivitas>>, $StreamProvider<List<Aktivitas>> {
  AktivitasUntukBlokProvider._({
    required AktivitasUntukBlokFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'aktivitasUntukBlokProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$aktivitasUntukBlokHash();

  @override
  String toString() {
    return r'aktivitasUntukBlokProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Aktivitas>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Aktivitas>> create(Ref ref) {
    final argument = this.argument as int;
    return aktivitasUntukBlok(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AktivitasUntukBlokProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$aktivitasUntukBlokHash() =>
    r'bfb396c51d3adf2f21739ec6b5a854f41b147390';

final class AktivitasUntukBlokFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Aktivitas>>, int> {
  AktivitasUntukBlokFamily._()
    : super(
        retry: null,
        name: r'aktivitasUntukBlokProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AktivitasUntukBlokProvider call(int blokId) =>
      AktivitasUntukBlokProvider._(argument: blokId, from: this);

  @override
  String toString() => r'aktivitasUntukBlokProvider';
}

@ProviderFor(materialUntukAktivitas)
final materialUntukAktivitasProvider = MaterialUntukAktivitasFamily._();

final class MaterialUntukAktivitasProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MaterialBahan>>,
          List<MaterialBahan>,
          Stream<List<MaterialBahan>>
        >
    with
        $FutureModifier<List<MaterialBahan>>,
        $StreamProvider<List<MaterialBahan>> {
  MaterialUntukAktivitasProvider._({
    required MaterialUntukAktivitasFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'materialUntukAktivitasProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$materialUntukAktivitasHash();

  @override
  String toString() {
    return r'materialUntukAktivitasProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<MaterialBahan>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MaterialBahan>> create(Ref ref) {
    final argument = this.argument as int;
    return materialUntukAktivitas(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MaterialUntukAktivitasProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$materialUntukAktivitasHash() =>
    r'f41aa2e3ef954b42f53901659e86ae380f5a1d63';

final class MaterialUntukAktivitasFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<MaterialBahan>>, int> {
  MaterialUntukAktivitasFamily._()
    : super(
        retry: null,
        name: r'materialUntukAktivitasProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MaterialUntukAktivitasProvider call(int aktivitasId) =>
      MaterialUntukAktivitasProvider._(argument: aktivitasId, from: this);

  @override
  String toString() => r'materialUntukAktivitasProvider';
}

@ProviderFor(jadwalList)
final jadwalListProvider = JadwalListProvider._();

final class JadwalListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<JadwalPerawatan>>,
          List<JadwalPerawatan>,
          Stream<List<JadwalPerawatan>>
        >
    with
        $FutureModifier<List<JadwalPerawatan>>,
        $StreamProvider<List<JadwalPerawatan>> {
  JadwalListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'jadwalListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$jadwalListHash();

  @$internal
  @override
  $StreamProviderElement<List<JadwalPerawatan>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<JadwalPerawatan>> create(Ref ref) {
    return jadwalList(ref);
  }
}

String _$jadwalListHash() => r'5542b5a1b6b41ab40dba76f9acea4c2ee80f2fa4';

@ProviderFor(jadwalUntukBlok)
final jadwalUntukBlokProvider = JadwalUntukBlokFamily._();

final class JadwalUntukBlokProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<JadwalPerawatan>>,
          List<JadwalPerawatan>,
          Stream<List<JadwalPerawatan>>
        >
    with
        $FutureModifier<List<JadwalPerawatan>>,
        $StreamProvider<List<JadwalPerawatan>> {
  JadwalUntukBlokProvider._({
    required JadwalUntukBlokFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'jadwalUntukBlokProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$jadwalUntukBlokHash();

  @override
  String toString() {
    return r'jadwalUntukBlokProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<JadwalPerawatan>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<JadwalPerawatan>> create(Ref ref) {
    final argument = this.argument as int;
    return jadwalUntukBlok(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is JadwalUntukBlokProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$jadwalUntukBlokHash() => r'1ac2461d15bc722da8a7b3c0cb18182ab8dd6395';

final class JadwalUntukBlokFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<JadwalPerawatan>>, int> {
  JadwalUntukBlokFamily._()
    : super(
        retry: null,
        name: r'jadwalUntukBlokProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  JadwalUntukBlokProvider call(int blokId) =>
      JadwalUntukBlokProvider._(argument: blokId, from: this);

  @override
  String toString() => r'jadwalUntukBlokProvider';
}
