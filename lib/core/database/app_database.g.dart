// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
mixin _$BlokLahanDaoMixin on DatabaseAccessor<AppDatabase> {
  $BlokLahanTable get blokLahan => attachedDatabase.blokLahan;
  $RotasiPanenTable get rotasiPanen => attachedDatabase.rotasiPanen;
  $LogPanenTable get logPanen => attachedDatabase.logPanen;
  $PanenBlokTable get panenBlok => attachedDatabase.panenBlok;
  BlokLahanDaoManager get managers => BlokLahanDaoManager(this);
}

class BlokLahanDaoManager {
  final _$BlokLahanDaoMixin _db;
  BlokLahanDaoManager(this._db);
  $$BlokLahanTableTableManager get blokLahan =>
      $$BlokLahanTableTableManager(_db.attachedDatabase, _db.blokLahan);
  $$RotasiPanenTableTableManager get rotasiPanen =>
      $$RotasiPanenTableTableManager(_db.attachedDatabase, _db.rotasiPanen);
  $$LogPanenTableTableManager get logPanen =>
      $$LogPanenTableTableManager(_db.attachedDatabase, _db.logPanen);
  $$PanenBlokTableTableManager get panenBlok =>
      $$PanenBlokTableTableManager(_db.attachedDatabase, _db.panenBlok);
}

mixin _$PerawatanDaoMixin on DatabaseAccessor<AppDatabase> {
  $BlokLahanTable get blokLahan => attachedDatabase.blokLahan;
  $AktivitasPerawatanTable get aktivitasPerawatan =>
      attachedDatabase.aktivitasPerawatan;
  $DetailMaterialTable get detailMaterial => attachedDatabase.detailMaterial;
  $JadwalRotasiTable get jadwalRotasi => attachedDatabase.jadwalRotasi;
  PerawatanDaoManager get managers => PerawatanDaoManager(this);
}

class PerawatanDaoManager {
  final _$PerawatanDaoMixin _db;
  PerawatanDaoManager(this._db);
  $$BlokLahanTableTableManager get blokLahan =>
      $$BlokLahanTableTableManager(_db.attachedDatabase, _db.blokLahan);
  $$AktivitasPerawatanTableTableManager get aktivitasPerawatan =>
      $$AktivitasPerawatanTableTableManager(
        _db.attachedDatabase,
        _db.aktivitasPerawatan,
      );
  $$DetailMaterialTableTableManager get detailMaterial =>
      $$DetailMaterialTableTableManager(
        _db.attachedDatabase,
        _db.detailMaterial,
      );
  $$JadwalRotasiTableTableManager get jadwalRotasi =>
      $$JadwalRotasiTableTableManager(_db.attachedDatabase, _db.jadwalRotasi);
}

mixin _$PanenDaoMixin on DatabaseAccessor<AppDatabase> {
  $BlokLahanTable get blokLahan => attachedDatabase.blokLahan;
  $RotasiPanenTable get rotasiPanen => attachedDatabase.rotasiPanen;
  $LogPanenTable get logPanen => attachedDatabase.logPanen;
  $PotonganPanenTable get potonganPanen => attachedDatabase.potonganPanen;
  $PanenBlokTable get panenBlok => attachedDatabase.panenBlok;
  PanenDaoManager get managers => PanenDaoManager(this);
}

class PanenDaoManager {
  final _$PanenDaoMixin _db;
  PanenDaoManager(this._db);
  $$BlokLahanTableTableManager get blokLahan =>
      $$BlokLahanTableTableManager(_db.attachedDatabase, _db.blokLahan);
  $$RotasiPanenTableTableManager get rotasiPanen =>
      $$RotasiPanenTableTableManager(_db.attachedDatabase, _db.rotasiPanen);
  $$LogPanenTableTableManager get logPanen =>
      $$LogPanenTableTableManager(_db.attachedDatabase, _db.logPanen);
  $$PotonganPanenTableTableManager get potonganPanen =>
      $$PotonganPanenTableTableManager(_db.attachedDatabase, _db.potonganPanen);
  $$PanenBlokTableTableManager get panenBlok =>
      $$PanenBlokTableTableManager(_db.attachedDatabase, _db.panenBlok);
}

mixin _$CatatanDaoMixin on DatabaseAccessor<AppDatabase> {
  $BlokLahanTable get blokLahan => attachedDatabase.blokLahan;
  $CatatanBebasTable get catatanBebas => attachedDatabase.catatanBebas;
  $CatatanTabunganTable get catatanTabungan => attachedDatabase.catatanTabungan;
  CatatanDaoManager get managers => CatatanDaoManager(this);
}

class CatatanDaoManager {
  final _$CatatanDaoMixin _db;
  CatatanDaoManager(this._db);
  $$BlokLahanTableTableManager get blokLahan =>
      $$BlokLahanTableTableManager(_db.attachedDatabase, _db.blokLahan);
  $$CatatanBebasTableTableManager get catatanBebas =>
      $$CatatanBebasTableTableManager(_db.attachedDatabase, _db.catatanBebas);
  $$CatatanTabunganTableTableManager get catatanTabungan =>
      $$CatatanTabunganTableTableManager(
        _db.attachedDatabase,
        _db.catatanTabungan,
      );
}

class $BlokLahanTable extends BlokLahan
    with TableInfo<$BlokLahanTable, BlokLahanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlokLahanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _namaBlokMeta = const VerificationMeta(
    'namaBlok',
  );
  @override
  late final GeneratedColumn<String> namaBlok = GeneratedColumn<String>(
    'nama_blok',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _luasHektarMeta = const VerificationMeta(
    'luasHektar',
  );
  @override
  late final GeneratedColumn<double> luasHektar = GeneratedColumn<double>(
    'luas_hektar',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jumlahPokokMeta = const VerificationMeta(
    'jumlahPokok',
  );
  @override
  late final GeneratedColumn<int> jumlahPokok = GeneratedColumn<int>(
    'jumlah_pokok',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tahunTanamMeta = const VerificationMeta(
    'tahunTanam',
  );
  @override
  late final GeneratedColumn<int> tahunTanam = GeneratedColumn<int>(
    'tahun_tanam',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    namaBlok,
    luasHektar,
    jumlahPokok,
    tahunTanam,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blok_lahan';
  @override
  VerificationContext validateIntegrity(
    Insertable<BlokLahanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama_blok')) {
      context.handle(
        _namaBlokMeta,
        namaBlok.isAcceptableOrUnknown(data['nama_blok']!, _namaBlokMeta),
      );
    } else if (isInserting) {
      context.missing(_namaBlokMeta);
    }
    if (data.containsKey('luas_hektar')) {
      context.handle(
        _luasHektarMeta,
        luasHektar.isAcceptableOrUnknown(data['luas_hektar']!, _luasHektarMeta),
      );
    } else if (isInserting) {
      context.missing(_luasHektarMeta);
    }
    if (data.containsKey('jumlah_pokok')) {
      context.handle(
        _jumlahPokokMeta,
        jumlahPokok.isAcceptableOrUnknown(
          data['jumlah_pokok']!,
          _jumlahPokokMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jumlahPokokMeta);
    }
    if (data.containsKey('tahun_tanam')) {
      context.handle(
        _tahunTanamMeta,
        tahunTanam.isAcceptableOrUnknown(data['tahun_tanam']!, _tahunTanamMeta),
      );
    } else if (isInserting) {
      context.missing(_tahunTanamMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BlokLahanData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlokLahanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      namaBlok: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_blok'],
      )!,
      luasHektar: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}luas_hektar'],
      )!,
      jumlahPokok: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jumlah_pokok'],
      )!,
      tahunTanam: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tahun_tanam'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BlokLahanTable createAlias(String alias) {
    return $BlokLahanTable(attachedDatabase, alias);
  }
}

class BlokLahanData extends DataClass implements Insertable<BlokLahanData> {
  final int id;
  final String namaBlok;
  final double luasHektar;
  final int jumlahPokok;
  final int tahunTanam;
  final DateTime createdAt;
  const BlokLahanData({
    required this.id,
    required this.namaBlok,
    required this.luasHektar,
    required this.jumlahPokok,
    required this.tahunTanam,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama_blok'] = Variable<String>(namaBlok);
    map['luas_hektar'] = Variable<double>(luasHektar);
    map['jumlah_pokok'] = Variable<int>(jumlahPokok);
    map['tahun_tanam'] = Variable<int>(tahunTanam);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BlokLahanCompanion toCompanion(bool nullToAbsent) {
    return BlokLahanCompanion(
      id: Value(id),
      namaBlok: Value(namaBlok),
      luasHektar: Value(luasHektar),
      jumlahPokok: Value(jumlahPokok),
      tahunTanam: Value(tahunTanam),
      createdAt: Value(createdAt),
    );
  }

  factory BlokLahanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlokLahanData(
      id: serializer.fromJson<int>(json['id']),
      namaBlok: serializer.fromJson<String>(json['namaBlok']),
      luasHektar: serializer.fromJson<double>(json['luasHektar']),
      jumlahPokok: serializer.fromJson<int>(json['jumlahPokok']),
      tahunTanam: serializer.fromJson<int>(json['tahunTanam']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'namaBlok': serializer.toJson<String>(namaBlok),
      'luasHektar': serializer.toJson<double>(luasHektar),
      'jumlahPokok': serializer.toJson<int>(jumlahPokok),
      'tahunTanam': serializer.toJson<int>(tahunTanam),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BlokLahanData copyWith({
    int? id,
    String? namaBlok,
    double? luasHektar,
    int? jumlahPokok,
    int? tahunTanam,
    DateTime? createdAt,
  }) => BlokLahanData(
    id: id ?? this.id,
    namaBlok: namaBlok ?? this.namaBlok,
    luasHektar: luasHektar ?? this.luasHektar,
    jumlahPokok: jumlahPokok ?? this.jumlahPokok,
    tahunTanam: tahunTanam ?? this.tahunTanam,
    createdAt: createdAt ?? this.createdAt,
  );
  BlokLahanData copyWithCompanion(BlokLahanCompanion data) {
    return BlokLahanData(
      id: data.id.present ? data.id.value : this.id,
      namaBlok: data.namaBlok.present ? data.namaBlok.value : this.namaBlok,
      luasHektar: data.luasHektar.present
          ? data.luasHektar.value
          : this.luasHektar,
      jumlahPokok: data.jumlahPokok.present
          ? data.jumlahPokok.value
          : this.jumlahPokok,
      tahunTanam: data.tahunTanam.present
          ? data.tahunTanam.value
          : this.tahunTanam,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlokLahanData(')
          ..write('id: $id, ')
          ..write('namaBlok: $namaBlok, ')
          ..write('luasHektar: $luasHektar, ')
          ..write('jumlahPokok: $jumlahPokok, ')
          ..write('tahunTanam: $tahunTanam, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, namaBlok, luasHektar, jumlahPokok, tahunTanam, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlokLahanData &&
          other.id == this.id &&
          other.namaBlok == this.namaBlok &&
          other.luasHektar == this.luasHektar &&
          other.jumlahPokok == this.jumlahPokok &&
          other.tahunTanam == this.tahunTanam &&
          other.createdAt == this.createdAt);
}

class BlokLahanCompanion extends UpdateCompanion<BlokLahanData> {
  final Value<int> id;
  final Value<String> namaBlok;
  final Value<double> luasHektar;
  final Value<int> jumlahPokok;
  final Value<int> tahunTanam;
  final Value<DateTime> createdAt;
  const BlokLahanCompanion({
    this.id = const Value.absent(),
    this.namaBlok = const Value.absent(),
    this.luasHektar = const Value.absent(),
    this.jumlahPokok = const Value.absent(),
    this.tahunTanam = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BlokLahanCompanion.insert({
    this.id = const Value.absent(),
    required String namaBlok,
    required double luasHektar,
    required int jumlahPokok,
    required int tahunTanam,
    this.createdAt = const Value.absent(),
  }) : namaBlok = Value(namaBlok),
       luasHektar = Value(luasHektar),
       jumlahPokok = Value(jumlahPokok),
       tahunTanam = Value(tahunTanam);
  static Insertable<BlokLahanData> custom({
    Expression<int>? id,
    Expression<String>? namaBlok,
    Expression<double>? luasHektar,
    Expression<int>? jumlahPokok,
    Expression<int>? tahunTanam,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (namaBlok != null) 'nama_blok': namaBlok,
      if (luasHektar != null) 'luas_hektar': luasHektar,
      if (jumlahPokok != null) 'jumlah_pokok': jumlahPokok,
      if (tahunTanam != null) 'tahun_tanam': tahunTanam,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BlokLahanCompanion copyWith({
    Value<int>? id,
    Value<String>? namaBlok,
    Value<double>? luasHektar,
    Value<int>? jumlahPokok,
    Value<int>? tahunTanam,
    Value<DateTime>? createdAt,
  }) {
    return BlokLahanCompanion(
      id: id ?? this.id,
      namaBlok: namaBlok ?? this.namaBlok,
      luasHektar: luasHektar ?? this.luasHektar,
      jumlahPokok: jumlahPokok ?? this.jumlahPokok,
      tahunTanam: tahunTanam ?? this.tahunTanam,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (namaBlok.present) {
      map['nama_blok'] = Variable<String>(namaBlok.value);
    }
    if (luasHektar.present) {
      map['luas_hektar'] = Variable<double>(luasHektar.value);
    }
    if (jumlahPokok.present) {
      map['jumlah_pokok'] = Variable<int>(jumlahPokok.value);
    }
    if (tahunTanam.present) {
      map['tahun_tanam'] = Variable<int>(tahunTanam.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlokLahanCompanion(')
          ..write('id: $id, ')
          ..write('namaBlok: $namaBlok, ')
          ..write('luasHektar: $luasHektar, ')
          ..write('jumlahPokok: $jumlahPokok, ')
          ..write('tahunTanam: $tahunTanam, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AktivitasPerawatanTable extends AktivitasPerawatan
    with TableInfo<$AktivitasPerawatanTable, AktivitasPerawatanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AktivitasPerawatanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _blokIdMeta = const VerificationMeta('blokId');
  @override
  late final GeneratedColumn<int> blokId = GeneratedColumn<int>(
    'blok_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES blok_lahan (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<DateTime> tanggal = GeneratedColumn<DateTime>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _biayaTenagaKerjaMeta = const VerificationMeta(
    'biayaTenagaKerja',
  );
  @override
  late final GeneratedColumn<double> biayaTenagaKerja = GeneratedColumn<double>(
    'biaya_tenaga_kerja',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalBiayaMaterialMeta =
      const VerificationMeta('totalBiayaMaterial');
  @override
  late final GeneratedColumn<double> totalBiayaMaterial =
      GeneratedColumn<double>(
        'total_biaya_material',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    blokId,
    kategori,
    tanggal,
    biayaTenagaKerja,
    totalBiayaMaterial,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aktivitas_perawatan';
  @override
  VerificationContext validateIntegrity(
    Insertable<AktivitasPerawatanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('blok_id')) {
      context.handle(
        _blokIdMeta,
        blokId.isAcceptableOrUnknown(data['blok_id']!, _blokIdMeta),
      );
    } else if (isInserting) {
      context.missing(_blokIdMeta);
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    } else if (isInserting) {
      context.missing(_kategoriMeta);
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('biaya_tenaga_kerja')) {
      context.handle(
        _biayaTenagaKerjaMeta,
        biayaTenagaKerja.isAcceptableOrUnknown(
          data['biaya_tenaga_kerja']!,
          _biayaTenagaKerjaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_biayaTenagaKerjaMeta);
    }
    if (data.containsKey('total_biaya_material')) {
      context.handle(
        _totalBiayaMaterialMeta,
        totalBiayaMaterial.isAcceptableOrUnknown(
          data['total_biaya_material']!,
          _totalBiayaMaterialMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalBiayaMaterialMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AktivitasPerawatanData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AktivitasPerawatanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      blokId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blok_id'],
      )!,
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal'],
      )!,
      biayaTenagaKerja: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}biaya_tenaga_kerja'],
      )!,
      totalBiayaMaterial: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_biaya_material'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $AktivitasPerawatanTable createAlias(String alias) {
    return $AktivitasPerawatanTable(attachedDatabase, alias);
  }
}

class AktivitasPerawatanData extends DataClass
    implements Insertable<AktivitasPerawatanData> {
  final int id;
  final int blokId;
  final String kategori;
  final DateTime tanggal;
  final double biayaTenagaKerja;
  final double totalBiayaMaterial;
  final String? catatan;
  const AktivitasPerawatanData({
    required this.id,
    required this.blokId,
    required this.kategori,
    required this.tanggal,
    required this.biayaTenagaKerja,
    required this.totalBiayaMaterial,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['blok_id'] = Variable<int>(blokId);
    map['kategori'] = Variable<String>(kategori);
    map['tanggal'] = Variable<DateTime>(tanggal);
    map['biaya_tenaga_kerja'] = Variable<double>(biayaTenagaKerja);
    map['total_biaya_material'] = Variable<double>(totalBiayaMaterial);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  AktivitasPerawatanCompanion toCompanion(bool nullToAbsent) {
    return AktivitasPerawatanCompanion(
      id: Value(id),
      blokId: Value(blokId),
      kategori: Value(kategori),
      tanggal: Value(tanggal),
      biayaTenagaKerja: Value(biayaTenagaKerja),
      totalBiayaMaterial: Value(totalBiayaMaterial),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory AktivitasPerawatanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AktivitasPerawatanData(
      id: serializer.fromJson<int>(json['id']),
      blokId: serializer.fromJson<int>(json['blokId']),
      kategori: serializer.fromJson<String>(json['kategori']),
      tanggal: serializer.fromJson<DateTime>(json['tanggal']),
      biayaTenagaKerja: serializer.fromJson<double>(json['biayaTenagaKerja']),
      totalBiayaMaterial: serializer.fromJson<double>(
        json['totalBiayaMaterial'],
      ),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'blokId': serializer.toJson<int>(blokId),
      'kategori': serializer.toJson<String>(kategori),
      'tanggal': serializer.toJson<DateTime>(tanggal),
      'biayaTenagaKerja': serializer.toJson<double>(biayaTenagaKerja),
      'totalBiayaMaterial': serializer.toJson<double>(totalBiayaMaterial),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  AktivitasPerawatanData copyWith({
    int? id,
    int? blokId,
    String? kategori,
    DateTime? tanggal,
    double? biayaTenagaKerja,
    double? totalBiayaMaterial,
    Value<String?> catatan = const Value.absent(),
  }) => AktivitasPerawatanData(
    id: id ?? this.id,
    blokId: blokId ?? this.blokId,
    kategori: kategori ?? this.kategori,
    tanggal: tanggal ?? this.tanggal,
    biayaTenagaKerja: biayaTenagaKerja ?? this.biayaTenagaKerja,
    totalBiayaMaterial: totalBiayaMaterial ?? this.totalBiayaMaterial,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  AktivitasPerawatanData copyWithCompanion(AktivitasPerawatanCompanion data) {
    return AktivitasPerawatanData(
      id: data.id.present ? data.id.value : this.id,
      blokId: data.blokId.present ? data.blokId.value : this.blokId,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      biayaTenagaKerja: data.biayaTenagaKerja.present
          ? data.biayaTenagaKerja.value
          : this.biayaTenagaKerja,
      totalBiayaMaterial: data.totalBiayaMaterial.present
          ? data.totalBiayaMaterial.value
          : this.totalBiayaMaterial,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AktivitasPerawatanData(')
          ..write('id: $id, ')
          ..write('blokId: $blokId, ')
          ..write('kategori: $kategori, ')
          ..write('tanggal: $tanggal, ')
          ..write('biayaTenagaKerja: $biayaTenagaKerja, ')
          ..write('totalBiayaMaterial: $totalBiayaMaterial, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    blokId,
    kategori,
    tanggal,
    biayaTenagaKerja,
    totalBiayaMaterial,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AktivitasPerawatanData &&
          other.id == this.id &&
          other.blokId == this.blokId &&
          other.kategori == this.kategori &&
          other.tanggal == this.tanggal &&
          other.biayaTenagaKerja == this.biayaTenagaKerja &&
          other.totalBiayaMaterial == this.totalBiayaMaterial &&
          other.catatan == this.catatan);
}

class AktivitasPerawatanCompanion
    extends UpdateCompanion<AktivitasPerawatanData> {
  final Value<int> id;
  final Value<int> blokId;
  final Value<String> kategori;
  final Value<DateTime> tanggal;
  final Value<double> biayaTenagaKerja;
  final Value<double> totalBiayaMaterial;
  final Value<String?> catatan;
  const AktivitasPerawatanCompanion({
    this.id = const Value.absent(),
    this.blokId = const Value.absent(),
    this.kategori = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.biayaTenagaKerja = const Value.absent(),
    this.totalBiayaMaterial = const Value.absent(),
    this.catatan = const Value.absent(),
  });
  AktivitasPerawatanCompanion.insert({
    this.id = const Value.absent(),
    required int blokId,
    required String kategori,
    required DateTime tanggal,
    required double biayaTenagaKerja,
    required double totalBiayaMaterial,
    this.catatan = const Value.absent(),
  }) : blokId = Value(blokId),
       kategori = Value(kategori),
       tanggal = Value(tanggal),
       biayaTenagaKerja = Value(biayaTenagaKerja),
       totalBiayaMaterial = Value(totalBiayaMaterial);
  static Insertable<AktivitasPerawatanData> custom({
    Expression<int>? id,
    Expression<int>? blokId,
    Expression<String>? kategori,
    Expression<DateTime>? tanggal,
    Expression<double>? biayaTenagaKerja,
    Expression<double>? totalBiayaMaterial,
    Expression<String>? catatan,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (blokId != null) 'blok_id': blokId,
      if (kategori != null) 'kategori': kategori,
      if (tanggal != null) 'tanggal': tanggal,
      if (biayaTenagaKerja != null) 'biaya_tenaga_kerja': biayaTenagaKerja,
      if (totalBiayaMaterial != null)
        'total_biaya_material': totalBiayaMaterial,
      if (catatan != null) 'catatan': catatan,
    });
  }

  AktivitasPerawatanCompanion copyWith({
    Value<int>? id,
    Value<int>? blokId,
    Value<String>? kategori,
    Value<DateTime>? tanggal,
    Value<double>? biayaTenagaKerja,
    Value<double>? totalBiayaMaterial,
    Value<String?>? catatan,
  }) {
    return AktivitasPerawatanCompanion(
      id: id ?? this.id,
      blokId: blokId ?? this.blokId,
      kategori: kategori ?? this.kategori,
      tanggal: tanggal ?? this.tanggal,
      biayaTenagaKerja: biayaTenagaKerja ?? this.biayaTenagaKerja,
      totalBiayaMaterial: totalBiayaMaterial ?? this.totalBiayaMaterial,
      catatan: catatan ?? this.catatan,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (blokId.present) {
      map['blok_id'] = Variable<int>(blokId.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<DateTime>(tanggal.value);
    }
    if (biayaTenagaKerja.present) {
      map['biaya_tenaga_kerja'] = Variable<double>(biayaTenagaKerja.value);
    }
    if (totalBiayaMaterial.present) {
      map['total_biaya_material'] = Variable<double>(totalBiayaMaterial.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AktivitasPerawatanCompanion(')
          ..write('id: $id, ')
          ..write('blokId: $blokId, ')
          ..write('kategori: $kategori, ')
          ..write('tanggal: $tanggal, ')
          ..write('biayaTenagaKerja: $biayaTenagaKerja, ')
          ..write('totalBiayaMaterial: $totalBiayaMaterial, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }
}

class $DetailMaterialTable extends DetailMaterial
    with TableInfo<$DetailMaterialTable, DetailMaterialData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DetailMaterialTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _aktivitasIdMeta = const VerificationMeta(
    'aktivitasId',
  );
  @override
  late final GeneratedColumn<int> aktivitasId = GeneratedColumn<int>(
    'aktivitas_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES aktivitas_perawatan (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _namaBahanMeta = const VerificationMeta(
    'namaBahan',
  );
  @override
  late final GeneratedColumn<String> namaBahan = GeneratedColumn<String>(
    'nama_bahan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosisPerPokokMeta = const VerificationMeta(
    'dosisPerPokok',
  );
  @override
  late final GeneratedColumn<double> dosisPerPokok = GeneratedColumn<double>(
    'dosis_per_pokok',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jumlahTotalMeta = const VerificationMeta(
    'jumlahTotal',
  );
  @override
  late final GeneratedColumn<double> jumlahTotal = GeneratedColumn<double>(
    'jumlah_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _satuanMeta = const VerificationMeta('satuan');
  @override
  late final GeneratedColumn<String> satuan = GeneratedColumn<String>(
    'satuan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaSatuanMeta = const VerificationMeta(
    'hargaSatuan',
  );
  @override
  late final GeneratedColumn<double> hargaSatuan = GeneratedColumn<double>(
    'harga_satuan',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    aktivitasId,
    namaBahan,
    dosisPerPokok,
    jumlahTotal,
    satuan,
    hargaSatuan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'detail_material';
  @override
  VerificationContext validateIntegrity(
    Insertable<DetailMaterialData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('aktivitas_id')) {
      context.handle(
        _aktivitasIdMeta,
        aktivitasId.isAcceptableOrUnknown(
          data['aktivitas_id']!,
          _aktivitasIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aktivitasIdMeta);
    }
    if (data.containsKey('nama_bahan')) {
      context.handle(
        _namaBahanMeta,
        namaBahan.isAcceptableOrUnknown(data['nama_bahan']!, _namaBahanMeta),
      );
    } else if (isInserting) {
      context.missing(_namaBahanMeta);
    }
    if (data.containsKey('dosis_per_pokok')) {
      context.handle(
        _dosisPerPokokMeta,
        dosisPerPokok.isAcceptableOrUnknown(
          data['dosis_per_pokok']!,
          _dosisPerPokokMeta,
        ),
      );
    }
    if (data.containsKey('jumlah_total')) {
      context.handle(
        _jumlahTotalMeta,
        jumlahTotal.isAcceptableOrUnknown(
          data['jumlah_total']!,
          _jumlahTotalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jumlahTotalMeta);
    }
    if (data.containsKey('satuan')) {
      context.handle(
        _satuanMeta,
        satuan.isAcceptableOrUnknown(data['satuan']!, _satuanMeta),
      );
    } else if (isInserting) {
      context.missing(_satuanMeta);
    }
    if (data.containsKey('harga_satuan')) {
      context.handle(
        _hargaSatuanMeta,
        hargaSatuan.isAcceptableOrUnknown(
          data['harga_satuan']!,
          _hargaSatuanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaSatuanMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DetailMaterialData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DetailMaterialData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      aktivitasId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}aktivitas_id'],
      )!,
      namaBahan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_bahan'],
      )!,
      dosisPerPokok: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dosis_per_pokok'],
      ),
      jumlahTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}jumlah_total'],
      )!,
      satuan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satuan'],
      )!,
      hargaSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_satuan'],
      )!,
    );
  }

  @override
  $DetailMaterialTable createAlias(String alias) {
    return $DetailMaterialTable(attachedDatabase, alias);
  }
}

class DetailMaterialData extends DataClass
    implements Insertable<DetailMaterialData> {
  final int id;
  final int aktivitasId;
  final String namaBahan;
  final double? dosisPerPokok;
  final double jumlahTotal;
  final String satuan;
  final double hargaSatuan;
  const DetailMaterialData({
    required this.id,
    required this.aktivitasId,
    required this.namaBahan,
    this.dosisPerPokok,
    required this.jumlahTotal,
    required this.satuan,
    required this.hargaSatuan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['aktivitas_id'] = Variable<int>(aktivitasId);
    map['nama_bahan'] = Variable<String>(namaBahan);
    if (!nullToAbsent || dosisPerPokok != null) {
      map['dosis_per_pokok'] = Variable<double>(dosisPerPokok);
    }
    map['jumlah_total'] = Variable<double>(jumlahTotal);
    map['satuan'] = Variable<String>(satuan);
    map['harga_satuan'] = Variable<double>(hargaSatuan);
    return map;
  }

  DetailMaterialCompanion toCompanion(bool nullToAbsent) {
    return DetailMaterialCompanion(
      id: Value(id),
      aktivitasId: Value(aktivitasId),
      namaBahan: Value(namaBahan),
      dosisPerPokok: dosisPerPokok == null && nullToAbsent
          ? const Value.absent()
          : Value(dosisPerPokok),
      jumlahTotal: Value(jumlahTotal),
      satuan: Value(satuan),
      hargaSatuan: Value(hargaSatuan),
    );
  }

  factory DetailMaterialData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DetailMaterialData(
      id: serializer.fromJson<int>(json['id']),
      aktivitasId: serializer.fromJson<int>(json['aktivitasId']),
      namaBahan: serializer.fromJson<String>(json['namaBahan']),
      dosisPerPokok: serializer.fromJson<double?>(json['dosisPerPokok']),
      jumlahTotal: serializer.fromJson<double>(json['jumlahTotal']),
      satuan: serializer.fromJson<String>(json['satuan']),
      hargaSatuan: serializer.fromJson<double>(json['hargaSatuan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'aktivitasId': serializer.toJson<int>(aktivitasId),
      'namaBahan': serializer.toJson<String>(namaBahan),
      'dosisPerPokok': serializer.toJson<double?>(dosisPerPokok),
      'jumlahTotal': serializer.toJson<double>(jumlahTotal),
      'satuan': serializer.toJson<String>(satuan),
      'hargaSatuan': serializer.toJson<double>(hargaSatuan),
    };
  }

  DetailMaterialData copyWith({
    int? id,
    int? aktivitasId,
    String? namaBahan,
    Value<double?> dosisPerPokok = const Value.absent(),
    double? jumlahTotal,
    String? satuan,
    double? hargaSatuan,
  }) => DetailMaterialData(
    id: id ?? this.id,
    aktivitasId: aktivitasId ?? this.aktivitasId,
    namaBahan: namaBahan ?? this.namaBahan,
    dosisPerPokok: dosisPerPokok.present
        ? dosisPerPokok.value
        : this.dosisPerPokok,
    jumlahTotal: jumlahTotal ?? this.jumlahTotal,
    satuan: satuan ?? this.satuan,
    hargaSatuan: hargaSatuan ?? this.hargaSatuan,
  );
  DetailMaterialData copyWithCompanion(DetailMaterialCompanion data) {
    return DetailMaterialData(
      id: data.id.present ? data.id.value : this.id,
      aktivitasId: data.aktivitasId.present
          ? data.aktivitasId.value
          : this.aktivitasId,
      namaBahan: data.namaBahan.present ? data.namaBahan.value : this.namaBahan,
      dosisPerPokok: data.dosisPerPokok.present
          ? data.dosisPerPokok.value
          : this.dosisPerPokok,
      jumlahTotal: data.jumlahTotal.present
          ? data.jumlahTotal.value
          : this.jumlahTotal,
      satuan: data.satuan.present ? data.satuan.value : this.satuan,
      hargaSatuan: data.hargaSatuan.present
          ? data.hargaSatuan.value
          : this.hargaSatuan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DetailMaterialData(')
          ..write('id: $id, ')
          ..write('aktivitasId: $aktivitasId, ')
          ..write('namaBahan: $namaBahan, ')
          ..write('dosisPerPokok: $dosisPerPokok, ')
          ..write('jumlahTotal: $jumlahTotal, ')
          ..write('satuan: $satuan, ')
          ..write('hargaSatuan: $hargaSatuan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    aktivitasId,
    namaBahan,
    dosisPerPokok,
    jumlahTotal,
    satuan,
    hargaSatuan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DetailMaterialData &&
          other.id == this.id &&
          other.aktivitasId == this.aktivitasId &&
          other.namaBahan == this.namaBahan &&
          other.dosisPerPokok == this.dosisPerPokok &&
          other.jumlahTotal == this.jumlahTotal &&
          other.satuan == this.satuan &&
          other.hargaSatuan == this.hargaSatuan);
}

class DetailMaterialCompanion extends UpdateCompanion<DetailMaterialData> {
  final Value<int> id;
  final Value<int> aktivitasId;
  final Value<String> namaBahan;
  final Value<double?> dosisPerPokok;
  final Value<double> jumlahTotal;
  final Value<String> satuan;
  final Value<double> hargaSatuan;
  const DetailMaterialCompanion({
    this.id = const Value.absent(),
    this.aktivitasId = const Value.absent(),
    this.namaBahan = const Value.absent(),
    this.dosisPerPokok = const Value.absent(),
    this.jumlahTotal = const Value.absent(),
    this.satuan = const Value.absent(),
    this.hargaSatuan = const Value.absent(),
  });
  DetailMaterialCompanion.insert({
    this.id = const Value.absent(),
    required int aktivitasId,
    required String namaBahan,
    this.dosisPerPokok = const Value.absent(),
    required double jumlahTotal,
    required String satuan,
    required double hargaSatuan,
  }) : aktivitasId = Value(aktivitasId),
       namaBahan = Value(namaBahan),
       jumlahTotal = Value(jumlahTotal),
       satuan = Value(satuan),
       hargaSatuan = Value(hargaSatuan);
  static Insertable<DetailMaterialData> custom({
    Expression<int>? id,
    Expression<int>? aktivitasId,
    Expression<String>? namaBahan,
    Expression<double>? dosisPerPokok,
    Expression<double>? jumlahTotal,
    Expression<String>? satuan,
    Expression<double>? hargaSatuan,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (aktivitasId != null) 'aktivitas_id': aktivitasId,
      if (namaBahan != null) 'nama_bahan': namaBahan,
      if (dosisPerPokok != null) 'dosis_per_pokok': dosisPerPokok,
      if (jumlahTotal != null) 'jumlah_total': jumlahTotal,
      if (satuan != null) 'satuan': satuan,
      if (hargaSatuan != null) 'harga_satuan': hargaSatuan,
    });
  }

  DetailMaterialCompanion copyWith({
    Value<int>? id,
    Value<int>? aktivitasId,
    Value<String>? namaBahan,
    Value<double?>? dosisPerPokok,
    Value<double>? jumlahTotal,
    Value<String>? satuan,
    Value<double>? hargaSatuan,
  }) {
    return DetailMaterialCompanion(
      id: id ?? this.id,
      aktivitasId: aktivitasId ?? this.aktivitasId,
      namaBahan: namaBahan ?? this.namaBahan,
      dosisPerPokok: dosisPerPokok ?? this.dosisPerPokok,
      jumlahTotal: jumlahTotal ?? this.jumlahTotal,
      satuan: satuan ?? this.satuan,
      hargaSatuan: hargaSatuan ?? this.hargaSatuan,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (aktivitasId.present) {
      map['aktivitas_id'] = Variable<int>(aktivitasId.value);
    }
    if (namaBahan.present) {
      map['nama_bahan'] = Variable<String>(namaBahan.value);
    }
    if (dosisPerPokok.present) {
      map['dosis_per_pokok'] = Variable<double>(dosisPerPokok.value);
    }
    if (jumlahTotal.present) {
      map['jumlah_total'] = Variable<double>(jumlahTotal.value);
    }
    if (satuan.present) {
      map['satuan'] = Variable<String>(satuan.value);
    }
    if (hargaSatuan.present) {
      map['harga_satuan'] = Variable<double>(hargaSatuan.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DetailMaterialCompanion(')
          ..write('id: $id, ')
          ..write('aktivitasId: $aktivitasId, ')
          ..write('namaBahan: $namaBahan, ')
          ..write('dosisPerPokok: $dosisPerPokok, ')
          ..write('jumlahTotal: $jumlahTotal, ')
          ..write('satuan: $satuan, ')
          ..write('hargaSatuan: $hargaSatuan')
          ..write(')'))
        .toString();
  }
}

class $JadwalRotasiTable extends JadwalRotasi
    with TableInfo<$JadwalRotasiTable, JadwalRotasiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JadwalRotasiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _blokIdMeta = const VerificationMeta('blokId');
  @override
  late final GeneratedColumn<int> blokId = GeneratedColumn<int>(
    'blok_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES blok_lahan (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalHariMeta = const VerificationMeta(
    'intervalHari',
  );
  @override
  late final GeneratedColumn<int> intervalHari = GeneratedColumn<int>(
    'interval_hari',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalTerakhirMeta = const VerificationMeta(
    'tanggalTerakhir',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalTerakhir =
      GeneratedColumn<DateTime>(
        'tanggal_terakhir',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _tanggalBerikutnyaMeta = const VerificationMeta(
    'tanggalBerikutnya',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalBerikutnya =
      GeneratedColumn<DateTime>(
        'tanggal_berikutnya',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    blokId,
    kategori,
    intervalHari,
    tanggalTerakhir,
    tanggalBerikutnya,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'jadwal_rotasi';
  @override
  VerificationContext validateIntegrity(
    Insertable<JadwalRotasiData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('blok_id')) {
      context.handle(
        _blokIdMeta,
        blokId.isAcceptableOrUnknown(data['blok_id']!, _blokIdMeta),
      );
    } else if (isInserting) {
      context.missing(_blokIdMeta);
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    } else if (isInserting) {
      context.missing(_kategoriMeta);
    }
    if (data.containsKey('interval_hari')) {
      context.handle(
        _intervalHariMeta,
        intervalHari.isAcceptableOrUnknown(
          data['interval_hari']!,
          _intervalHariMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalHariMeta);
    }
    if (data.containsKey('tanggal_terakhir')) {
      context.handle(
        _tanggalTerakhirMeta,
        tanggalTerakhir.isAcceptableOrUnknown(
          data['tanggal_terakhir']!,
          _tanggalTerakhirMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalTerakhirMeta);
    }
    if (data.containsKey('tanggal_berikutnya')) {
      context.handle(
        _tanggalBerikutnyaMeta,
        tanggalBerikutnya.isAcceptableOrUnknown(
          data['tanggal_berikutnya']!,
          _tanggalBerikutnyaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalBerikutnyaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JadwalRotasiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JadwalRotasiData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      blokId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blok_id'],
      )!,
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      )!,
      intervalHari: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_hari'],
      )!,
      tanggalTerakhir: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_terakhir'],
      )!,
      tanggalBerikutnya: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_berikutnya'],
      )!,
    );
  }

  @override
  $JadwalRotasiTable createAlias(String alias) {
    return $JadwalRotasiTable(attachedDatabase, alias);
  }
}

class JadwalRotasiData extends DataClass
    implements Insertable<JadwalRotasiData> {
  final int id;
  final int blokId;
  final String kategori;
  final int intervalHari;
  final DateTime tanggalTerakhir;
  final DateTime tanggalBerikutnya;
  const JadwalRotasiData({
    required this.id,
    required this.blokId,
    required this.kategori,
    required this.intervalHari,
    required this.tanggalTerakhir,
    required this.tanggalBerikutnya,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['blok_id'] = Variable<int>(blokId);
    map['kategori'] = Variable<String>(kategori);
    map['interval_hari'] = Variable<int>(intervalHari);
    map['tanggal_terakhir'] = Variable<DateTime>(tanggalTerakhir);
    map['tanggal_berikutnya'] = Variable<DateTime>(tanggalBerikutnya);
    return map;
  }

  JadwalRotasiCompanion toCompanion(bool nullToAbsent) {
    return JadwalRotasiCompanion(
      id: Value(id),
      blokId: Value(blokId),
      kategori: Value(kategori),
      intervalHari: Value(intervalHari),
      tanggalTerakhir: Value(tanggalTerakhir),
      tanggalBerikutnya: Value(tanggalBerikutnya),
    );
  }

  factory JadwalRotasiData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JadwalRotasiData(
      id: serializer.fromJson<int>(json['id']),
      blokId: serializer.fromJson<int>(json['blokId']),
      kategori: serializer.fromJson<String>(json['kategori']),
      intervalHari: serializer.fromJson<int>(json['intervalHari']),
      tanggalTerakhir: serializer.fromJson<DateTime>(json['tanggalTerakhir']),
      tanggalBerikutnya: serializer.fromJson<DateTime>(
        json['tanggalBerikutnya'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'blokId': serializer.toJson<int>(blokId),
      'kategori': serializer.toJson<String>(kategori),
      'intervalHari': serializer.toJson<int>(intervalHari),
      'tanggalTerakhir': serializer.toJson<DateTime>(tanggalTerakhir),
      'tanggalBerikutnya': serializer.toJson<DateTime>(tanggalBerikutnya),
    };
  }

  JadwalRotasiData copyWith({
    int? id,
    int? blokId,
    String? kategori,
    int? intervalHari,
    DateTime? tanggalTerakhir,
    DateTime? tanggalBerikutnya,
  }) => JadwalRotasiData(
    id: id ?? this.id,
    blokId: blokId ?? this.blokId,
    kategori: kategori ?? this.kategori,
    intervalHari: intervalHari ?? this.intervalHari,
    tanggalTerakhir: tanggalTerakhir ?? this.tanggalTerakhir,
    tanggalBerikutnya: tanggalBerikutnya ?? this.tanggalBerikutnya,
  );
  JadwalRotasiData copyWithCompanion(JadwalRotasiCompanion data) {
    return JadwalRotasiData(
      id: data.id.present ? data.id.value : this.id,
      blokId: data.blokId.present ? data.blokId.value : this.blokId,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      intervalHari: data.intervalHari.present
          ? data.intervalHari.value
          : this.intervalHari,
      tanggalTerakhir: data.tanggalTerakhir.present
          ? data.tanggalTerakhir.value
          : this.tanggalTerakhir,
      tanggalBerikutnya: data.tanggalBerikutnya.present
          ? data.tanggalBerikutnya.value
          : this.tanggalBerikutnya,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JadwalRotasiData(')
          ..write('id: $id, ')
          ..write('blokId: $blokId, ')
          ..write('kategori: $kategori, ')
          ..write('intervalHari: $intervalHari, ')
          ..write('tanggalTerakhir: $tanggalTerakhir, ')
          ..write('tanggalBerikutnya: $tanggalBerikutnya')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    blokId,
    kategori,
    intervalHari,
    tanggalTerakhir,
    tanggalBerikutnya,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JadwalRotasiData &&
          other.id == this.id &&
          other.blokId == this.blokId &&
          other.kategori == this.kategori &&
          other.intervalHari == this.intervalHari &&
          other.tanggalTerakhir == this.tanggalTerakhir &&
          other.tanggalBerikutnya == this.tanggalBerikutnya);
}

class JadwalRotasiCompanion extends UpdateCompanion<JadwalRotasiData> {
  final Value<int> id;
  final Value<int> blokId;
  final Value<String> kategori;
  final Value<int> intervalHari;
  final Value<DateTime> tanggalTerakhir;
  final Value<DateTime> tanggalBerikutnya;
  const JadwalRotasiCompanion({
    this.id = const Value.absent(),
    this.blokId = const Value.absent(),
    this.kategori = const Value.absent(),
    this.intervalHari = const Value.absent(),
    this.tanggalTerakhir = const Value.absent(),
    this.tanggalBerikutnya = const Value.absent(),
  });
  JadwalRotasiCompanion.insert({
    this.id = const Value.absent(),
    required int blokId,
    required String kategori,
    required int intervalHari,
    required DateTime tanggalTerakhir,
    required DateTime tanggalBerikutnya,
  }) : blokId = Value(blokId),
       kategori = Value(kategori),
       intervalHari = Value(intervalHari),
       tanggalTerakhir = Value(tanggalTerakhir),
       tanggalBerikutnya = Value(tanggalBerikutnya);
  static Insertable<JadwalRotasiData> custom({
    Expression<int>? id,
    Expression<int>? blokId,
    Expression<String>? kategori,
    Expression<int>? intervalHari,
    Expression<DateTime>? tanggalTerakhir,
    Expression<DateTime>? tanggalBerikutnya,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (blokId != null) 'blok_id': blokId,
      if (kategori != null) 'kategori': kategori,
      if (intervalHari != null) 'interval_hari': intervalHari,
      if (tanggalTerakhir != null) 'tanggal_terakhir': tanggalTerakhir,
      if (tanggalBerikutnya != null) 'tanggal_berikutnya': tanggalBerikutnya,
    });
  }

  JadwalRotasiCompanion copyWith({
    Value<int>? id,
    Value<int>? blokId,
    Value<String>? kategori,
    Value<int>? intervalHari,
    Value<DateTime>? tanggalTerakhir,
    Value<DateTime>? tanggalBerikutnya,
  }) {
    return JadwalRotasiCompanion(
      id: id ?? this.id,
      blokId: blokId ?? this.blokId,
      kategori: kategori ?? this.kategori,
      intervalHari: intervalHari ?? this.intervalHari,
      tanggalTerakhir: tanggalTerakhir ?? this.tanggalTerakhir,
      tanggalBerikutnya: tanggalBerikutnya ?? this.tanggalBerikutnya,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (blokId.present) {
      map['blok_id'] = Variable<int>(blokId.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (intervalHari.present) {
      map['interval_hari'] = Variable<int>(intervalHari.value);
    }
    if (tanggalTerakhir.present) {
      map['tanggal_terakhir'] = Variable<DateTime>(tanggalTerakhir.value);
    }
    if (tanggalBerikutnya.present) {
      map['tanggal_berikutnya'] = Variable<DateTime>(tanggalBerikutnya.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JadwalRotasiCompanion(')
          ..write('id: $id, ')
          ..write('blokId: $blokId, ')
          ..write('kategori: $kategori, ')
          ..write('intervalHari: $intervalHari, ')
          ..write('tanggalTerakhir: $tanggalTerakhir, ')
          ..write('tanggalBerikutnya: $tanggalBerikutnya')
          ..write(')'))
        .toString();
  }
}

class $RotasiPanenTable extends RotasiPanen
    with TableInfo<$RotasiPanenTable, RotasiPanenData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RotasiPanenTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalMulaiMeta = const VerificationMeta(
    'tanggalMulai',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalMulai = GeneratedColumn<DateTime>(
    'tanggal_mulai',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalSelesaiMeta = const VerificationMeta(
    'tanggalSelesai',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalSelesai =
      GeneratedColumn<DateTime>(
        'tanggal_selesai',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _biayaTransportMeta = const VerificationMeta(
    'biayaTransport',
  );
  @override
  late final GeneratedColumn<double> biayaTransport = GeneratedColumn<double>(
    'biaya_transport',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    tanggalMulai,
    tanggalSelesai,
    biayaTransport,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rotasi_panen';
  @override
  VerificationContext validateIntegrity(
    Insertable<RotasiPanenData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('tanggal_mulai')) {
      context.handle(
        _tanggalMulaiMeta,
        tanggalMulai.isAcceptableOrUnknown(
          data['tanggal_mulai']!,
          _tanggalMulaiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalMulaiMeta);
    }
    if (data.containsKey('tanggal_selesai')) {
      context.handle(
        _tanggalSelesaiMeta,
        tanggalSelesai.isAcceptableOrUnknown(
          data['tanggal_selesai']!,
          _tanggalSelesaiMeta,
        ),
      );
    }
    if (data.containsKey('biaya_transport')) {
      context.handle(
        _biayaTransportMeta,
        biayaTransport.isAcceptableOrUnknown(
          data['biaya_transport']!,
          _biayaTransportMeta,
        ),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RotasiPanenData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RotasiPanenData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      tanggalMulai: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_mulai'],
      )!,
      tanggalSelesai: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_selesai'],
      ),
      biayaTransport: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}biaya_transport'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $RotasiPanenTable createAlias(String alias) {
    return $RotasiPanenTable(attachedDatabase, alias);
  }
}

class RotasiPanenData extends DataClass implements Insertable<RotasiPanenData> {
  final int id;
  final String nama;
  final DateTime tanggalMulai;
  final DateTime? tanggalSelesai;
  final double biayaTransport;
  final String? catatan;
  const RotasiPanenData({
    required this.id,
    required this.nama,
    required this.tanggalMulai,
    this.tanggalSelesai,
    required this.biayaTransport,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    map['tanggal_mulai'] = Variable<DateTime>(tanggalMulai);
    if (!nullToAbsent || tanggalSelesai != null) {
      map['tanggal_selesai'] = Variable<DateTime>(tanggalSelesai);
    }
    map['biaya_transport'] = Variable<double>(biayaTransport);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  RotasiPanenCompanion toCompanion(bool nullToAbsent) {
    return RotasiPanenCompanion(
      id: Value(id),
      nama: Value(nama),
      tanggalMulai: Value(tanggalMulai),
      tanggalSelesai: tanggalSelesai == null && nullToAbsent
          ? const Value.absent()
          : Value(tanggalSelesai),
      biayaTransport: Value(biayaTransport),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory RotasiPanenData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RotasiPanenData(
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      tanggalMulai: serializer.fromJson<DateTime>(json['tanggalMulai']),
      tanggalSelesai: serializer.fromJson<DateTime?>(json['tanggalSelesai']),
      biayaTransport: serializer.fromJson<double>(json['biayaTransport']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'tanggalMulai': serializer.toJson<DateTime>(tanggalMulai),
      'tanggalSelesai': serializer.toJson<DateTime?>(tanggalSelesai),
      'biayaTransport': serializer.toJson<double>(biayaTransport),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  RotasiPanenData copyWith({
    int? id,
    String? nama,
    DateTime? tanggalMulai,
    Value<DateTime?> tanggalSelesai = const Value.absent(),
    double? biayaTransport,
    Value<String?> catatan = const Value.absent(),
  }) => RotasiPanenData(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    tanggalMulai: tanggalMulai ?? this.tanggalMulai,
    tanggalSelesai: tanggalSelesai.present
        ? tanggalSelesai.value
        : this.tanggalSelesai,
    biayaTransport: biayaTransport ?? this.biayaTransport,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  RotasiPanenData copyWithCompanion(RotasiPanenCompanion data) {
    return RotasiPanenData(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      tanggalMulai: data.tanggalMulai.present
          ? data.tanggalMulai.value
          : this.tanggalMulai,
      tanggalSelesai: data.tanggalSelesai.present
          ? data.tanggalSelesai.value
          : this.tanggalSelesai,
      biayaTransport: data.biayaTransport.present
          ? data.biayaTransport.value
          : this.biayaTransport,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RotasiPanenData(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('tanggalMulai: $tanggalMulai, ')
          ..write('tanggalSelesai: $tanggalSelesai, ')
          ..write('biayaTransport: $biayaTransport, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nama,
    tanggalMulai,
    tanggalSelesai,
    biayaTransport,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RotasiPanenData &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.tanggalMulai == this.tanggalMulai &&
          other.tanggalSelesai == this.tanggalSelesai &&
          other.biayaTransport == this.biayaTransport &&
          other.catatan == this.catatan);
}

class RotasiPanenCompanion extends UpdateCompanion<RotasiPanenData> {
  final Value<int> id;
  final Value<String> nama;
  final Value<DateTime> tanggalMulai;
  final Value<DateTime?> tanggalSelesai;
  final Value<double> biayaTransport;
  final Value<String?> catatan;
  const RotasiPanenCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.tanggalMulai = const Value.absent(),
    this.tanggalSelesai = const Value.absent(),
    this.biayaTransport = const Value.absent(),
    this.catatan = const Value.absent(),
  });
  RotasiPanenCompanion.insert({
    this.id = const Value.absent(),
    required String nama,
    required DateTime tanggalMulai,
    this.tanggalSelesai = const Value.absent(),
    this.biayaTransport = const Value.absent(),
    this.catatan = const Value.absent(),
  }) : nama = Value(nama),
       tanggalMulai = Value(tanggalMulai);
  static Insertable<RotasiPanenData> custom({
    Expression<int>? id,
    Expression<String>? nama,
    Expression<DateTime>? tanggalMulai,
    Expression<DateTime>? tanggalSelesai,
    Expression<double>? biayaTransport,
    Expression<String>? catatan,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (tanggalMulai != null) 'tanggal_mulai': tanggalMulai,
      if (tanggalSelesai != null) 'tanggal_selesai': tanggalSelesai,
      if (biayaTransport != null) 'biaya_transport': biayaTransport,
      if (catatan != null) 'catatan': catatan,
    });
  }

  RotasiPanenCompanion copyWith({
    Value<int>? id,
    Value<String>? nama,
    Value<DateTime>? tanggalMulai,
    Value<DateTime?>? tanggalSelesai,
    Value<double>? biayaTransport,
    Value<String?>? catatan,
  }) {
    return RotasiPanenCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      tanggalMulai: tanggalMulai ?? this.tanggalMulai,
      tanggalSelesai: tanggalSelesai ?? this.tanggalSelesai,
      biayaTransport: biayaTransport ?? this.biayaTransport,
      catatan: catatan ?? this.catatan,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (tanggalMulai.present) {
      map['tanggal_mulai'] = Variable<DateTime>(tanggalMulai.value);
    }
    if (tanggalSelesai.present) {
      map['tanggal_selesai'] = Variable<DateTime>(tanggalSelesai.value);
    }
    if (biayaTransport.present) {
      map['biaya_transport'] = Variable<double>(biayaTransport.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RotasiPanenCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('tanggalMulai: $tanggalMulai, ')
          ..write('tanggalSelesai: $tanggalSelesai, ')
          ..write('biayaTransport: $biayaTransport, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }
}

class $LogPanenTable extends LogPanen
    with TableInfo<$LogPanenTable, LogPanenData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogPanenTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _blokIdMeta = const VerificationMeta('blokId');
  @override
  late final GeneratedColumn<int> blokId = GeneratedColumn<int>(
    'blok_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES blok_lahan (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _rotasiIdMeta = const VerificationMeta(
    'rotasiId',
  );
  @override
  late final GeneratedColumn<int> rotasiId = GeneratedColumn<int>(
    'rotasi_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rotasi_panen (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<DateTime> tanggal = GeneratedColumn<DateTime>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jumlahJanjangMeta = const VerificationMeta(
    'jumlahJanjang',
  );
  @override
  late final GeneratedColumn<int> jumlahJanjang = GeneratedColumn<int>(
    'jumlah_janjang',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratKgMeta = const VerificationMeta(
    'beratKg',
  );
  @override
  late final GeneratedColumn<double> beratKg = GeneratedColumn<double>(
    'berat_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradingPersenMeta = const VerificationMeta(
    'gradingPersen',
  );
  @override
  late final GeneratedColumn<double> gradingPersen = GeneratedColumn<double>(
    'grading_persen',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _hargaPerKgMeta = const VerificationMeta(
    'hargaPerKg',
  );
  @override
  late final GeneratedColumn<double> hargaPerKg = GeneratedColumn<double>(
    'harga_per_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _biayaPanenMeta = const VerificationMeta(
    'biayaPanen',
  );
  @override
  late final GeneratedColumn<double> biayaPanen = GeneratedColumn<double>(
    'biaya_panen',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _biayaPanenPerKgMeta = const VerificationMeta(
    'biayaPanenPerKg',
  );
  @override
  late final GeneratedColumn<double> biayaPanenPerKg = GeneratedColumn<double>(
    'biaya_panen_per_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    blokId,
    rotasiId,
    tanggal,
    jumlahJanjang,
    beratKg,
    gradingPersen,
    hargaPerKg,
    biayaPanen,
    biayaPanenPerKg,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_panen';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogPanenData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('blok_id')) {
      context.handle(
        _blokIdMeta,
        blokId.isAcceptableOrUnknown(data['blok_id']!, _blokIdMeta),
      );
    } else if (isInserting) {
      context.missing(_blokIdMeta);
    }
    if (data.containsKey('rotasi_id')) {
      context.handle(
        _rotasiIdMeta,
        rotasiId.isAcceptableOrUnknown(data['rotasi_id']!, _rotasiIdMeta),
      );
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('jumlah_janjang')) {
      context.handle(
        _jumlahJanjangMeta,
        jumlahJanjang.isAcceptableOrUnknown(
          data['jumlah_janjang']!,
          _jumlahJanjangMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jumlahJanjangMeta);
    }
    if (data.containsKey('berat_kg')) {
      context.handle(
        _beratKgMeta,
        beratKg.isAcceptableOrUnknown(data['berat_kg']!, _beratKgMeta),
      );
    } else if (isInserting) {
      context.missing(_beratKgMeta);
    }
    if (data.containsKey('grading_persen')) {
      context.handle(
        _gradingPersenMeta,
        gradingPersen.isAcceptableOrUnknown(
          data['grading_persen']!,
          _gradingPersenMeta,
        ),
      );
    }
    if (data.containsKey('harga_per_kg')) {
      context.handle(
        _hargaPerKgMeta,
        hargaPerKg.isAcceptableOrUnknown(
          data['harga_per_kg']!,
          _hargaPerKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaPerKgMeta);
    }
    if (data.containsKey('biaya_panen')) {
      context.handle(
        _biayaPanenMeta,
        biayaPanen.isAcceptableOrUnknown(data['biaya_panen']!, _biayaPanenMeta),
      );
    } else if (isInserting) {
      context.missing(_biayaPanenMeta);
    }
    if (data.containsKey('biaya_panen_per_kg')) {
      context.handle(
        _biayaPanenPerKgMeta,
        biayaPanenPerKg.isAcceptableOrUnknown(
          data['biaya_panen_per_kg']!,
          _biayaPanenPerKgMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogPanenData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogPanenData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      blokId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blok_id'],
      )!,
      rotasiId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rotasi_id'],
      ),
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal'],
      )!,
      jumlahJanjang: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jumlah_janjang'],
      )!,
      beratKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_kg'],
      )!,
      gradingPersen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grading_persen'],
      )!,
      hargaPerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga_per_kg'],
      )!,
      biayaPanen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}biaya_panen'],
      )!,
      biayaPanenPerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}biaya_panen_per_kg'],
      ),
    );
  }

  @override
  $LogPanenTable createAlias(String alias) {
    return $LogPanenTable(attachedDatabase, alias);
  }
}

class LogPanenData extends DataClass implements Insertable<LogPanenData> {
  final int id;
  final int blokId;
  final int? rotasiId;
  final DateTime tanggal;
  final int jumlahJanjang;
  final double beratKg;
  final double gradingPersen;
  final double hargaPerKg;
  final double biayaPanen;
  final double? biayaPanenPerKg;
  const LogPanenData({
    required this.id,
    required this.blokId,
    this.rotasiId,
    required this.tanggal,
    required this.jumlahJanjang,
    required this.beratKg,
    required this.gradingPersen,
    required this.hargaPerKg,
    required this.biayaPanen,
    this.biayaPanenPerKg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['blok_id'] = Variable<int>(blokId);
    if (!nullToAbsent || rotasiId != null) {
      map['rotasi_id'] = Variable<int>(rotasiId);
    }
    map['tanggal'] = Variable<DateTime>(tanggal);
    map['jumlah_janjang'] = Variable<int>(jumlahJanjang);
    map['berat_kg'] = Variable<double>(beratKg);
    map['grading_persen'] = Variable<double>(gradingPersen);
    map['harga_per_kg'] = Variable<double>(hargaPerKg);
    map['biaya_panen'] = Variable<double>(biayaPanen);
    if (!nullToAbsent || biayaPanenPerKg != null) {
      map['biaya_panen_per_kg'] = Variable<double>(biayaPanenPerKg);
    }
    return map;
  }

  LogPanenCompanion toCompanion(bool nullToAbsent) {
    return LogPanenCompanion(
      id: Value(id),
      blokId: Value(blokId),
      rotasiId: rotasiId == null && nullToAbsent
          ? const Value.absent()
          : Value(rotasiId),
      tanggal: Value(tanggal),
      jumlahJanjang: Value(jumlahJanjang),
      beratKg: Value(beratKg),
      gradingPersen: Value(gradingPersen),
      hargaPerKg: Value(hargaPerKg),
      biayaPanen: Value(biayaPanen),
      biayaPanenPerKg: biayaPanenPerKg == null && nullToAbsent
          ? const Value.absent()
          : Value(biayaPanenPerKg),
    );
  }

  factory LogPanenData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogPanenData(
      id: serializer.fromJson<int>(json['id']),
      blokId: serializer.fromJson<int>(json['blokId']),
      rotasiId: serializer.fromJson<int?>(json['rotasiId']),
      tanggal: serializer.fromJson<DateTime>(json['tanggal']),
      jumlahJanjang: serializer.fromJson<int>(json['jumlahJanjang']),
      beratKg: serializer.fromJson<double>(json['beratKg']),
      gradingPersen: serializer.fromJson<double>(json['gradingPersen']),
      hargaPerKg: serializer.fromJson<double>(json['hargaPerKg']),
      biayaPanen: serializer.fromJson<double>(json['biayaPanen']),
      biayaPanenPerKg: serializer.fromJson<double?>(json['biayaPanenPerKg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'blokId': serializer.toJson<int>(blokId),
      'rotasiId': serializer.toJson<int?>(rotasiId),
      'tanggal': serializer.toJson<DateTime>(tanggal),
      'jumlahJanjang': serializer.toJson<int>(jumlahJanjang),
      'beratKg': serializer.toJson<double>(beratKg),
      'gradingPersen': serializer.toJson<double>(gradingPersen),
      'hargaPerKg': serializer.toJson<double>(hargaPerKg),
      'biayaPanen': serializer.toJson<double>(biayaPanen),
      'biayaPanenPerKg': serializer.toJson<double?>(biayaPanenPerKg),
    };
  }

  LogPanenData copyWith({
    int? id,
    int? blokId,
    Value<int?> rotasiId = const Value.absent(),
    DateTime? tanggal,
    int? jumlahJanjang,
    double? beratKg,
    double? gradingPersen,
    double? hargaPerKg,
    double? biayaPanen,
    Value<double?> biayaPanenPerKg = const Value.absent(),
  }) => LogPanenData(
    id: id ?? this.id,
    blokId: blokId ?? this.blokId,
    rotasiId: rotasiId.present ? rotasiId.value : this.rotasiId,
    tanggal: tanggal ?? this.tanggal,
    jumlahJanjang: jumlahJanjang ?? this.jumlahJanjang,
    beratKg: beratKg ?? this.beratKg,
    gradingPersen: gradingPersen ?? this.gradingPersen,
    hargaPerKg: hargaPerKg ?? this.hargaPerKg,
    biayaPanen: biayaPanen ?? this.biayaPanen,
    biayaPanenPerKg: biayaPanenPerKg.present
        ? biayaPanenPerKg.value
        : this.biayaPanenPerKg,
  );
  LogPanenData copyWithCompanion(LogPanenCompanion data) {
    return LogPanenData(
      id: data.id.present ? data.id.value : this.id,
      blokId: data.blokId.present ? data.blokId.value : this.blokId,
      rotasiId: data.rotasiId.present ? data.rotasiId.value : this.rotasiId,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      jumlahJanjang: data.jumlahJanjang.present
          ? data.jumlahJanjang.value
          : this.jumlahJanjang,
      beratKg: data.beratKg.present ? data.beratKg.value : this.beratKg,
      gradingPersen: data.gradingPersen.present
          ? data.gradingPersen.value
          : this.gradingPersen,
      hargaPerKg: data.hargaPerKg.present
          ? data.hargaPerKg.value
          : this.hargaPerKg,
      biayaPanen: data.biayaPanen.present
          ? data.biayaPanen.value
          : this.biayaPanen,
      biayaPanenPerKg: data.biayaPanenPerKg.present
          ? data.biayaPanenPerKg.value
          : this.biayaPanenPerKg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogPanenData(')
          ..write('id: $id, ')
          ..write('blokId: $blokId, ')
          ..write('rotasiId: $rotasiId, ')
          ..write('tanggal: $tanggal, ')
          ..write('jumlahJanjang: $jumlahJanjang, ')
          ..write('beratKg: $beratKg, ')
          ..write('gradingPersen: $gradingPersen, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('biayaPanen: $biayaPanen, ')
          ..write('biayaPanenPerKg: $biayaPanenPerKg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    blokId,
    rotasiId,
    tanggal,
    jumlahJanjang,
    beratKg,
    gradingPersen,
    hargaPerKg,
    biayaPanen,
    biayaPanenPerKg,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogPanenData &&
          other.id == this.id &&
          other.blokId == this.blokId &&
          other.rotasiId == this.rotasiId &&
          other.tanggal == this.tanggal &&
          other.jumlahJanjang == this.jumlahJanjang &&
          other.beratKg == this.beratKg &&
          other.gradingPersen == this.gradingPersen &&
          other.hargaPerKg == this.hargaPerKg &&
          other.biayaPanen == this.biayaPanen &&
          other.biayaPanenPerKg == this.biayaPanenPerKg);
}

class LogPanenCompanion extends UpdateCompanion<LogPanenData> {
  final Value<int> id;
  final Value<int> blokId;
  final Value<int?> rotasiId;
  final Value<DateTime> tanggal;
  final Value<int> jumlahJanjang;
  final Value<double> beratKg;
  final Value<double> gradingPersen;
  final Value<double> hargaPerKg;
  final Value<double> biayaPanen;
  final Value<double?> biayaPanenPerKg;
  const LogPanenCompanion({
    this.id = const Value.absent(),
    this.blokId = const Value.absent(),
    this.rotasiId = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.jumlahJanjang = const Value.absent(),
    this.beratKg = const Value.absent(),
    this.gradingPersen = const Value.absent(),
    this.hargaPerKg = const Value.absent(),
    this.biayaPanen = const Value.absent(),
    this.biayaPanenPerKg = const Value.absent(),
  });
  LogPanenCompanion.insert({
    this.id = const Value.absent(),
    required int blokId,
    this.rotasiId = const Value.absent(),
    required DateTime tanggal,
    required int jumlahJanjang,
    required double beratKg,
    this.gradingPersen = const Value.absent(),
    required double hargaPerKg,
    required double biayaPanen,
    this.biayaPanenPerKg = const Value.absent(),
  }) : blokId = Value(blokId),
       tanggal = Value(tanggal),
       jumlahJanjang = Value(jumlahJanjang),
       beratKg = Value(beratKg),
       hargaPerKg = Value(hargaPerKg),
       biayaPanen = Value(biayaPanen);
  static Insertable<LogPanenData> custom({
    Expression<int>? id,
    Expression<int>? blokId,
    Expression<int>? rotasiId,
    Expression<DateTime>? tanggal,
    Expression<int>? jumlahJanjang,
    Expression<double>? beratKg,
    Expression<double>? gradingPersen,
    Expression<double>? hargaPerKg,
    Expression<double>? biayaPanen,
    Expression<double>? biayaPanenPerKg,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (blokId != null) 'blok_id': blokId,
      if (rotasiId != null) 'rotasi_id': rotasiId,
      if (tanggal != null) 'tanggal': tanggal,
      if (jumlahJanjang != null) 'jumlah_janjang': jumlahJanjang,
      if (beratKg != null) 'berat_kg': beratKg,
      if (gradingPersen != null) 'grading_persen': gradingPersen,
      if (hargaPerKg != null) 'harga_per_kg': hargaPerKg,
      if (biayaPanen != null) 'biaya_panen': biayaPanen,
      if (biayaPanenPerKg != null) 'biaya_panen_per_kg': biayaPanenPerKg,
    });
  }

  LogPanenCompanion copyWith({
    Value<int>? id,
    Value<int>? blokId,
    Value<int?>? rotasiId,
    Value<DateTime>? tanggal,
    Value<int>? jumlahJanjang,
    Value<double>? beratKg,
    Value<double>? gradingPersen,
    Value<double>? hargaPerKg,
    Value<double>? biayaPanen,
    Value<double?>? biayaPanenPerKg,
  }) {
    return LogPanenCompanion(
      id: id ?? this.id,
      blokId: blokId ?? this.blokId,
      rotasiId: rotasiId ?? this.rotasiId,
      tanggal: tanggal ?? this.tanggal,
      jumlahJanjang: jumlahJanjang ?? this.jumlahJanjang,
      beratKg: beratKg ?? this.beratKg,
      gradingPersen: gradingPersen ?? this.gradingPersen,
      hargaPerKg: hargaPerKg ?? this.hargaPerKg,
      biayaPanen: biayaPanen ?? this.biayaPanen,
      biayaPanenPerKg: biayaPanenPerKg ?? this.biayaPanenPerKg,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (blokId.present) {
      map['blok_id'] = Variable<int>(blokId.value);
    }
    if (rotasiId.present) {
      map['rotasi_id'] = Variable<int>(rotasiId.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<DateTime>(tanggal.value);
    }
    if (jumlahJanjang.present) {
      map['jumlah_janjang'] = Variable<int>(jumlahJanjang.value);
    }
    if (beratKg.present) {
      map['berat_kg'] = Variable<double>(beratKg.value);
    }
    if (gradingPersen.present) {
      map['grading_persen'] = Variable<double>(gradingPersen.value);
    }
    if (hargaPerKg.present) {
      map['harga_per_kg'] = Variable<double>(hargaPerKg.value);
    }
    if (biayaPanen.present) {
      map['biaya_panen'] = Variable<double>(biayaPanen.value);
    }
    if (biayaPanenPerKg.present) {
      map['biaya_panen_per_kg'] = Variable<double>(biayaPanenPerKg.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogPanenCompanion(')
          ..write('id: $id, ')
          ..write('blokId: $blokId, ')
          ..write('rotasiId: $rotasiId, ')
          ..write('tanggal: $tanggal, ')
          ..write('jumlahJanjang: $jumlahJanjang, ')
          ..write('beratKg: $beratKg, ')
          ..write('gradingPersen: $gradingPersen, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('biayaPanen: $biayaPanen, ')
          ..write('biayaPanenPerKg: $biayaPanenPerKg')
          ..write(')'))
        .toString();
  }
}

class $PotonganPanenTable extends PotonganPanen
    with TableInfo<$PotonganPanenTable, PotonganPanenData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PotonganPanenTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _panenIdMeta = const VerificationMeta(
    'panenId',
  );
  @override
  late final GeneratedColumn<int> panenId = GeneratedColumn<int>(
    'panen_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES log_panen (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nilaiMeta = const VerificationMeta('nilai');
  @override
  late final GeneratedColumn<double> nilai = GeneratedColumn<double>(
    'nilai',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, panenId, nama, jenis, nilai];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'potongan_panen';
  @override
  VerificationContext validateIntegrity(
    Insertable<PotonganPanenData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('panen_id')) {
      context.handle(
        _panenIdMeta,
        panenId.isAcceptableOrUnknown(data['panen_id']!, _panenIdMeta),
      );
    } else if (isInserting) {
      context.missing(_panenIdMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('nilai')) {
      context.handle(
        _nilaiMeta,
        nilai.isAcceptableOrUnknown(data['nilai']!, _nilaiMeta),
      );
    } else if (isInserting) {
      context.missing(_nilaiMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PotonganPanenData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PotonganPanenData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      panenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}panen_id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      nilai: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nilai'],
      )!,
    );
  }

  @override
  $PotonganPanenTable createAlias(String alias) {
    return $PotonganPanenTable(attachedDatabase, alias);
  }
}

class PotonganPanenData extends DataClass
    implements Insertable<PotonganPanenData> {
  final int id;
  final int panenId;
  final String nama;

  /// Jenis nilai: `KG`, `PERSEN`, atau `RUPIAH`.
  final String jenis;
  final double nilai;
  const PotonganPanenData({
    required this.id,
    required this.panenId,
    required this.nama,
    required this.jenis,
    required this.nilai,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['panen_id'] = Variable<int>(panenId);
    map['nama'] = Variable<String>(nama);
    map['jenis'] = Variable<String>(jenis);
    map['nilai'] = Variable<double>(nilai);
    return map;
  }

  PotonganPanenCompanion toCompanion(bool nullToAbsent) {
    return PotonganPanenCompanion(
      id: Value(id),
      panenId: Value(panenId),
      nama: Value(nama),
      jenis: Value(jenis),
      nilai: Value(nilai),
    );
  }

  factory PotonganPanenData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PotonganPanenData(
      id: serializer.fromJson<int>(json['id']),
      panenId: serializer.fromJson<int>(json['panenId']),
      nama: serializer.fromJson<String>(json['nama']),
      jenis: serializer.fromJson<String>(json['jenis']),
      nilai: serializer.fromJson<double>(json['nilai']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'panenId': serializer.toJson<int>(panenId),
      'nama': serializer.toJson<String>(nama),
      'jenis': serializer.toJson<String>(jenis),
      'nilai': serializer.toJson<double>(nilai),
    };
  }

  PotonganPanenData copyWith({
    int? id,
    int? panenId,
    String? nama,
    String? jenis,
    double? nilai,
  }) => PotonganPanenData(
    id: id ?? this.id,
    panenId: panenId ?? this.panenId,
    nama: nama ?? this.nama,
    jenis: jenis ?? this.jenis,
    nilai: nilai ?? this.nilai,
  );
  PotonganPanenData copyWithCompanion(PotonganPanenCompanion data) {
    return PotonganPanenData(
      id: data.id.present ? data.id.value : this.id,
      panenId: data.panenId.present ? data.panenId.value : this.panenId,
      nama: data.nama.present ? data.nama.value : this.nama,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      nilai: data.nilai.present ? data.nilai.value : this.nilai,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PotonganPanenData(')
          ..write('id: $id, ')
          ..write('panenId: $panenId, ')
          ..write('nama: $nama, ')
          ..write('jenis: $jenis, ')
          ..write('nilai: $nilai')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, panenId, nama, jenis, nilai);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PotonganPanenData &&
          other.id == this.id &&
          other.panenId == this.panenId &&
          other.nama == this.nama &&
          other.jenis == this.jenis &&
          other.nilai == this.nilai);
}

class PotonganPanenCompanion extends UpdateCompanion<PotonganPanenData> {
  final Value<int> id;
  final Value<int> panenId;
  final Value<String> nama;
  final Value<String> jenis;
  final Value<double> nilai;
  const PotonganPanenCompanion({
    this.id = const Value.absent(),
    this.panenId = const Value.absent(),
    this.nama = const Value.absent(),
    this.jenis = const Value.absent(),
    this.nilai = const Value.absent(),
  });
  PotonganPanenCompanion.insert({
    this.id = const Value.absent(),
    required int panenId,
    required String nama,
    required String jenis,
    required double nilai,
  }) : panenId = Value(panenId),
       nama = Value(nama),
       jenis = Value(jenis),
       nilai = Value(nilai);
  static Insertable<PotonganPanenData> custom({
    Expression<int>? id,
    Expression<int>? panenId,
    Expression<String>? nama,
    Expression<String>? jenis,
    Expression<double>? nilai,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (panenId != null) 'panen_id': panenId,
      if (nama != null) 'nama': nama,
      if (jenis != null) 'jenis': jenis,
      if (nilai != null) 'nilai': nilai,
    });
  }

  PotonganPanenCompanion copyWith({
    Value<int>? id,
    Value<int>? panenId,
    Value<String>? nama,
    Value<String>? jenis,
    Value<double>? nilai,
  }) {
    return PotonganPanenCompanion(
      id: id ?? this.id,
      panenId: panenId ?? this.panenId,
      nama: nama ?? this.nama,
      jenis: jenis ?? this.jenis,
      nilai: nilai ?? this.nilai,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (panenId.present) {
      map['panen_id'] = Variable<int>(panenId.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (nilai.present) {
      map['nilai'] = Variable<double>(nilai.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PotonganPanenCompanion(')
          ..write('id: $id, ')
          ..write('panenId: $panenId, ')
          ..write('nama: $nama, ')
          ..write('jenis: $jenis, ')
          ..write('nilai: $nilai')
          ..write(')'))
        .toString();
  }
}

class $PanenBlokTable extends PanenBlok
    with TableInfo<$PanenBlokTable, PanenBlokData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PanenBlokTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _panenIdMeta = const VerificationMeta(
    'panenId',
  );
  @override
  late final GeneratedColumn<int> panenId = GeneratedColumn<int>(
    'panen_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES log_panen (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _blokIdMeta = const VerificationMeta('blokId');
  @override
  late final GeneratedColumn<int> blokId = GeneratedColumn<int>(
    'blok_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES blok_lahan (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [panenId, blokId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'panen_blok';
  @override
  VerificationContext validateIntegrity(
    Insertable<PanenBlokData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('panen_id')) {
      context.handle(
        _panenIdMeta,
        panenId.isAcceptableOrUnknown(data['panen_id']!, _panenIdMeta),
      );
    } else if (isInserting) {
      context.missing(_panenIdMeta);
    }
    if (data.containsKey('blok_id')) {
      context.handle(
        _blokIdMeta,
        blokId.isAcceptableOrUnknown(data['blok_id']!, _blokIdMeta),
      );
    } else if (isInserting) {
      context.missing(_blokIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {panenId, blokId};
  @override
  PanenBlokData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PanenBlokData(
      panenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}panen_id'],
      )!,
      blokId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blok_id'],
      )!,
    );
  }

  @override
  $PanenBlokTable createAlias(String alias) {
    return $PanenBlokTable(attachedDatabase, alias);
  }
}

class PanenBlokData extends DataClass implements Insertable<PanenBlokData> {
  final int panenId;
  final int blokId;
  const PanenBlokData({required this.panenId, required this.blokId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['panen_id'] = Variable<int>(panenId);
    map['blok_id'] = Variable<int>(blokId);
    return map;
  }

  PanenBlokCompanion toCompanion(bool nullToAbsent) {
    return PanenBlokCompanion(panenId: Value(panenId), blokId: Value(blokId));
  }

  factory PanenBlokData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PanenBlokData(
      panenId: serializer.fromJson<int>(json['panenId']),
      blokId: serializer.fromJson<int>(json['blokId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'panenId': serializer.toJson<int>(panenId),
      'blokId': serializer.toJson<int>(blokId),
    };
  }

  PanenBlokData copyWith({int? panenId, int? blokId}) => PanenBlokData(
    panenId: panenId ?? this.panenId,
    blokId: blokId ?? this.blokId,
  );
  PanenBlokData copyWithCompanion(PanenBlokCompanion data) {
    return PanenBlokData(
      panenId: data.panenId.present ? data.panenId.value : this.panenId,
      blokId: data.blokId.present ? data.blokId.value : this.blokId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PanenBlokData(')
          ..write('panenId: $panenId, ')
          ..write('blokId: $blokId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(panenId, blokId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PanenBlokData &&
          other.panenId == this.panenId &&
          other.blokId == this.blokId);
}

class PanenBlokCompanion extends UpdateCompanion<PanenBlokData> {
  final Value<int> panenId;
  final Value<int> blokId;
  final Value<int> rowid;
  const PanenBlokCompanion({
    this.panenId = const Value.absent(),
    this.blokId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PanenBlokCompanion.insert({
    required int panenId,
    required int blokId,
    this.rowid = const Value.absent(),
  }) : panenId = Value(panenId),
       blokId = Value(blokId);
  static Insertable<PanenBlokData> custom({
    Expression<int>? panenId,
    Expression<int>? blokId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (panenId != null) 'panen_id': panenId,
      if (blokId != null) 'blok_id': blokId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PanenBlokCompanion copyWith({
    Value<int>? panenId,
    Value<int>? blokId,
    Value<int>? rowid,
  }) {
    return PanenBlokCompanion(
      panenId: panenId ?? this.panenId,
      blokId: blokId ?? this.blokId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (panenId.present) {
      map['panen_id'] = Variable<int>(panenId.value);
    }
    if (blokId.present) {
      map['blok_id'] = Variable<int>(blokId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PanenBlokCompanion(')
          ..write('panenId: $panenId, ')
          ..write('blokId: $blokId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatatanBebasTable extends CatatanBebas
    with TableInfo<$CatatanBebasTable, CatatanBebasData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatatanBebasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _judulMeta = const VerificationMeta('judul');
  @override
  late final GeneratedColumn<String> judul = GeneratedColumn<String>(
    'judul',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isiMeta = const VerificationMeta('isi');
  @override
  late final GeneratedColumn<String> isi = GeneratedColumn<String>(
    'isi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blokIdMeta = const VerificationMeta('blokId');
  @override
  late final GeneratedColumn<int> blokId = GeneratedColumn<int>(
    'blok_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES blok_lahan (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _disematkanMeta = const VerificationMeta(
    'disematkan',
  );
  @override
  late final GeneratedColumn<bool> disematkan = GeneratedColumn<bool>(
    'disematkan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("disematkan" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    judul,
    isi,
    blokId,
    disematkan,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catatan_bebas';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatatanBebasData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('judul')) {
      context.handle(
        _judulMeta,
        judul.isAcceptableOrUnknown(data['judul']!, _judulMeta),
      );
    }
    if (data.containsKey('isi')) {
      context.handle(
        _isiMeta,
        isi.isAcceptableOrUnknown(data['isi']!, _isiMeta),
      );
    } else if (isInserting) {
      context.missing(_isiMeta);
    }
    if (data.containsKey('blok_id')) {
      context.handle(
        _blokIdMeta,
        blokId.isAcceptableOrUnknown(data['blok_id']!, _blokIdMeta),
      );
    }
    if (data.containsKey('disematkan')) {
      context.handle(
        _disematkanMeta,
        disematkan.isAcceptableOrUnknown(data['disematkan']!, _disematkanMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatatanBebasData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatatanBebasData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      judul: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}judul'],
      )!,
      isi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isi'],
      )!,
      blokId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blok_id'],
      ),
      disematkan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}disematkan'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CatatanBebasTable createAlias(String alias) {
    return $CatatanBebasTable(attachedDatabase, alias);
  }
}

class CatatanBebasData extends DataClass
    implements Insertable<CatatanBebasData> {
  final int id;
  final String judul;
  final String isi;
  final int? blokId;
  final bool disematkan;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CatatanBebasData({
    required this.id,
    required this.judul,
    required this.isi,
    this.blokId,
    required this.disematkan,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['judul'] = Variable<String>(judul);
    map['isi'] = Variable<String>(isi);
    if (!nullToAbsent || blokId != null) {
      map['blok_id'] = Variable<int>(blokId);
    }
    map['disematkan'] = Variable<bool>(disematkan);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CatatanBebasCompanion toCompanion(bool nullToAbsent) {
    return CatatanBebasCompanion(
      id: Value(id),
      judul: Value(judul),
      isi: Value(isi),
      blokId: blokId == null && nullToAbsent
          ? const Value.absent()
          : Value(blokId),
      disematkan: Value(disematkan),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CatatanBebasData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatatanBebasData(
      id: serializer.fromJson<int>(json['id']),
      judul: serializer.fromJson<String>(json['judul']),
      isi: serializer.fromJson<String>(json['isi']),
      blokId: serializer.fromJson<int?>(json['blokId']),
      disematkan: serializer.fromJson<bool>(json['disematkan']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'judul': serializer.toJson<String>(judul),
      'isi': serializer.toJson<String>(isi),
      'blokId': serializer.toJson<int?>(blokId),
      'disematkan': serializer.toJson<bool>(disematkan),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CatatanBebasData copyWith({
    int? id,
    String? judul,
    String? isi,
    Value<int?> blokId = const Value.absent(),
    bool? disematkan,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CatatanBebasData(
    id: id ?? this.id,
    judul: judul ?? this.judul,
    isi: isi ?? this.isi,
    blokId: blokId.present ? blokId.value : this.blokId,
    disematkan: disematkan ?? this.disematkan,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CatatanBebasData copyWithCompanion(CatatanBebasCompanion data) {
    return CatatanBebasData(
      id: data.id.present ? data.id.value : this.id,
      judul: data.judul.present ? data.judul.value : this.judul,
      isi: data.isi.present ? data.isi.value : this.isi,
      blokId: data.blokId.present ? data.blokId.value : this.blokId,
      disematkan: data.disematkan.present
          ? data.disematkan.value
          : this.disematkan,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatatanBebasData(')
          ..write('id: $id, ')
          ..write('judul: $judul, ')
          ..write('isi: $isi, ')
          ..write('blokId: $blokId, ')
          ..write('disematkan: $disematkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, judul, isi, blokId, disematkan, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatatanBebasData &&
          other.id == this.id &&
          other.judul == this.judul &&
          other.isi == this.isi &&
          other.blokId == this.blokId &&
          other.disematkan == this.disematkan &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CatatanBebasCompanion extends UpdateCompanion<CatatanBebasData> {
  final Value<int> id;
  final Value<String> judul;
  final Value<String> isi;
  final Value<int?> blokId;
  final Value<bool> disematkan;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CatatanBebasCompanion({
    this.id = const Value.absent(),
    this.judul = const Value.absent(),
    this.isi = const Value.absent(),
    this.blokId = const Value.absent(),
    this.disematkan = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CatatanBebasCompanion.insert({
    this.id = const Value.absent(),
    this.judul = const Value.absent(),
    required String isi,
    this.blokId = const Value.absent(),
    this.disematkan = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : isi = Value(isi);
  static Insertable<CatatanBebasData> custom({
    Expression<int>? id,
    Expression<String>? judul,
    Expression<String>? isi,
    Expression<int>? blokId,
    Expression<bool>? disematkan,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (judul != null) 'judul': judul,
      if (isi != null) 'isi': isi,
      if (blokId != null) 'blok_id': blokId,
      if (disematkan != null) 'disematkan': disematkan,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CatatanBebasCompanion copyWith({
    Value<int>? id,
    Value<String>? judul,
    Value<String>? isi,
    Value<int?>? blokId,
    Value<bool>? disematkan,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CatatanBebasCompanion(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      isi: isi ?? this.isi,
      blokId: blokId ?? this.blokId,
      disematkan: disematkan ?? this.disematkan,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (judul.present) {
      map['judul'] = Variable<String>(judul.value);
    }
    if (isi.present) {
      map['isi'] = Variable<String>(isi.value);
    }
    if (blokId.present) {
      map['blok_id'] = Variable<int>(blokId.value);
    }
    if (disematkan.present) {
      map['disematkan'] = Variable<bool>(disematkan.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatatanBebasCompanion(')
          ..write('id: $id, ')
          ..write('judul: $judul, ')
          ..write('isi: $isi, ')
          ..write('blokId: $blokId, ')
          ..write('disematkan: $disematkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CatatanTabunganTable extends CatatanTabungan
    with TableInfo<$CatatanTabunganTable, CatatanTabunganData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatatanTabunganTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nominalMeta = const VerificationMeta(
    'nominal',
  );
  @override
  late final GeneratedColumn<double> nominal = GeneratedColumn<double>(
    'nominal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<DateTime> tanggal = GeneratedColumn<DateTime>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    jenis,
    nominal,
    tanggal,
    keterangan,
    catatan,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catatan_tabungan';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatatanTabunganData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('nominal')) {
      context.handle(
        _nominalMeta,
        nominal.isAcceptableOrUnknown(data['nominal']!, _nominalMeta),
      );
    } else if (isInserting) {
      context.missing(_nominalMeta);
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatatanTabunganData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatatanTabunganData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      nominal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nominal'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal'],
      )!,
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CatatanTabunganTable createAlias(String alias) {
    return $CatatanTabunganTable(attachedDatabase, alias);
  }
}

class CatatanTabunganData extends DataClass
    implements Insertable<CatatanTabunganData> {
  final int id;

  /// Jenis mutasi: `SETOR` atau `TARIK`.
  final String jenis;
  final double nominal;
  final DateTime tanggal;
  final String keterangan;
  final String? catatan;
  final DateTime createdAt;
  const CatatanTabunganData({
    required this.id,
    required this.jenis,
    required this.nominal,
    required this.tanggal,
    required this.keterangan,
    this.catatan,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['jenis'] = Variable<String>(jenis);
    map['nominal'] = Variable<double>(nominal);
    map['tanggal'] = Variable<DateTime>(tanggal);
    map['keterangan'] = Variable<String>(keterangan);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CatatanTabunganCompanion toCompanion(bool nullToAbsent) {
    return CatatanTabunganCompanion(
      id: Value(id),
      jenis: Value(jenis),
      nominal: Value(nominal),
      tanggal: Value(tanggal),
      keterangan: Value(keterangan),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      createdAt: Value(createdAt),
    );
  }

  factory CatatanTabunganData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatatanTabunganData(
      id: serializer.fromJson<int>(json['id']),
      jenis: serializer.fromJson<String>(json['jenis']),
      nominal: serializer.fromJson<double>(json['nominal']),
      tanggal: serializer.fromJson<DateTime>(json['tanggal']),
      keterangan: serializer.fromJson<String>(json['keterangan']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'jenis': serializer.toJson<String>(jenis),
      'nominal': serializer.toJson<double>(nominal),
      'tanggal': serializer.toJson<DateTime>(tanggal),
      'keterangan': serializer.toJson<String>(keterangan),
      'catatan': serializer.toJson<String?>(catatan),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CatatanTabunganData copyWith({
    int? id,
    String? jenis,
    double? nominal,
    DateTime? tanggal,
    String? keterangan,
    Value<String?> catatan = const Value.absent(),
    DateTime? createdAt,
  }) => CatatanTabunganData(
    id: id ?? this.id,
    jenis: jenis ?? this.jenis,
    nominal: nominal ?? this.nominal,
    tanggal: tanggal ?? this.tanggal,
    keterangan: keterangan ?? this.keterangan,
    catatan: catatan.present ? catatan.value : this.catatan,
    createdAt: createdAt ?? this.createdAt,
  );
  CatatanTabunganData copyWithCompanion(CatatanTabunganCompanion data) {
    return CatatanTabunganData(
      id: data.id.present ? data.id.value : this.id,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      nominal: data.nominal.present ? data.nominal.value : this.nominal,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatatanTabunganData(')
          ..write('id: $id, ')
          ..write('jenis: $jenis, ')
          ..write('nominal: $nominal, ')
          ..write('tanggal: $tanggal, ')
          ..write('keterangan: $keterangan, ')
          ..write('catatan: $catatan, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, jenis, nominal, tanggal, keterangan, catatan, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatatanTabunganData &&
          other.id == this.id &&
          other.jenis == this.jenis &&
          other.nominal == this.nominal &&
          other.tanggal == this.tanggal &&
          other.keterangan == this.keterangan &&
          other.catatan == this.catatan &&
          other.createdAt == this.createdAt);
}

class CatatanTabunganCompanion extends UpdateCompanion<CatatanTabunganData> {
  final Value<int> id;
  final Value<String> jenis;
  final Value<double> nominal;
  final Value<DateTime> tanggal;
  final Value<String> keterangan;
  final Value<String?> catatan;
  final Value<DateTime> createdAt;
  const CatatanTabunganCompanion({
    this.id = const Value.absent(),
    this.jenis = const Value.absent(),
    this.nominal = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CatatanTabunganCompanion.insert({
    this.id = const Value.absent(),
    required String jenis,
    required double nominal,
    required DateTime tanggal,
    this.keterangan = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : jenis = Value(jenis),
       nominal = Value(nominal),
       tanggal = Value(tanggal);
  static Insertable<CatatanTabunganData> custom({
    Expression<int>? id,
    Expression<String>? jenis,
    Expression<double>? nominal,
    Expression<DateTime>? tanggal,
    Expression<String>? keterangan,
    Expression<String>? catatan,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (jenis != null) 'jenis': jenis,
      if (nominal != null) 'nominal': nominal,
      if (tanggal != null) 'tanggal': tanggal,
      if (keterangan != null) 'keterangan': keterangan,
      if (catatan != null) 'catatan': catatan,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CatatanTabunganCompanion copyWith({
    Value<int>? id,
    Value<String>? jenis,
    Value<double>? nominal,
    Value<DateTime>? tanggal,
    Value<String>? keterangan,
    Value<String?>? catatan,
    Value<DateTime>? createdAt,
  }) {
    return CatatanTabunganCompanion(
      id: id ?? this.id,
      jenis: jenis ?? this.jenis,
      nominal: nominal ?? this.nominal,
      tanggal: tanggal ?? this.tanggal,
      keterangan: keterangan ?? this.keterangan,
      catatan: catatan ?? this.catatan,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (nominal.present) {
      map['nominal'] = Variable<double>(nominal.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<DateTime>(tanggal.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatatanTabunganCompanion(')
          ..write('id: $id, ')
          ..write('jenis: $jenis, ')
          ..write('nominal: $nominal, ')
          ..write('tanggal: $tanggal, ')
          ..write('keterangan: $keterangan, ')
          ..write('catatan: $catatan, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PengaturanAplikasiTable extends PengaturanAplikasi
    with TableInfo<$PengaturanAplikasiTable, PengaturanAplikasiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PengaturanAplikasiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kunciMeta = const VerificationMeta('kunci');
  @override
  late final GeneratedColumn<String> kunci = GeneratedColumn<String>(
    'kunci',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nilaiMeta = const VerificationMeta('nilai');
  @override
  late final GeneratedColumn<String> nilai = GeneratedColumn<String>(
    'nilai',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [kunci, nilai];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pengaturan_aplikasi';
  @override
  VerificationContext validateIntegrity(
    Insertable<PengaturanAplikasiData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kunci')) {
      context.handle(
        _kunciMeta,
        kunci.isAcceptableOrUnknown(data['kunci']!, _kunciMeta),
      );
    } else if (isInserting) {
      context.missing(_kunciMeta);
    }
    if (data.containsKey('nilai')) {
      context.handle(
        _nilaiMeta,
        nilai.isAcceptableOrUnknown(data['nilai']!, _nilaiMeta),
      );
    } else if (isInserting) {
      context.missing(_nilaiMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kunci};
  @override
  PengaturanAplikasiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PengaturanAplikasiData(
      kunci: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kunci'],
      )!,
      nilai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai'],
      )!,
    );
  }

  @override
  $PengaturanAplikasiTable createAlias(String alias) {
    return $PengaturanAplikasiTable(attachedDatabase, alias);
  }
}

class PengaturanAplikasiData extends DataClass
    implements Insertable<PengaturanAplikasiData> {
  final String kunci;
  final String nilai;
  const PengaturanAplikasiData({required this.kunci, required this.nilai});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kunci'] = Variable<String>(kunci);
    map['nilai'] = Variable<String>(nilai);
    return map;
  }

  PengaturanAplikasiCompanion toCompanion(bool nullToAbsent) {
    return PengaturanAplikasiCompanion(
      kunci: Value(kunci),
      nilai: Value(nilai),
    );
  }

  factory PengaturanAplikasiData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PengaturanAplikasiData(
      kunci: serializer.fromJson<String>(json['kunci']),
      nilai: serializer.fromJson<String>(json['nilai']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kunci': serializer.toJson<String>(kunci),
      'nilai': serializer.toJson<String>(nilai),
    };
  }

  PengaturanAplikasiData copyWith({String? kunci, String? nilai}) =>
      PengaturanAplikasiData(
        kunci: kunci ?? this.kunci,
        nilai: nilai ?? this.nilai,
      );
  PengaturanAplikasiData copyWithCompanion(PengaturanAplikasiCompanion data) {
    return PengaturanAplikasiData(
      kunci: data.kunci.present ? data.kunci.value : this.kunci,
      nilai: data.nilai.present ? data.nilai.value : this.nilai,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PengaturanAplikasiData(')
          ..write('kunci: $kunci, ')
          ..write('nilai: $nilai')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(kunci, nilai);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PengaturanAplikasiData &&
          other.kunci == this.kunci &&
          other.nilai == this.nilai);
}

class PengaturanAplikasiCompanion
    extends UpdateCompanion<PengaturanAplikasiData> {
  final Value<String> kunci;
  final Value<String> nilai;
  final Value<int> rowid;
  const PengaturanAplikasiCompanion({
    this.kunci = const Value.absent(),
    this.nilai = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PengaturanAplikasiCompanion.insert({
    required String kunci,
    required String nilai,
    this.rowid = const Value.absent(),
  }) : kunci = Value(kunci),
       nilai = Value(nilai);
  static Insertable<PengaturanAplikasiData> custom({
    Expression<String>? kunci,
    Expression<String>? nilai,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kunci != null) 'kunci': kunci,
      if (nilai != null) 'nilai': nilai,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PengaturanAplikasiCompanion copyWith({
    Value<String>? kunci,
    Value<String>? nilai,
    Value<int>? rowid,
  }) {
    return PengaturanAplikasiCompanion(
      kunci: kunci ?? this.kunci,
      nilai: nilai ?? this.nilai,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kunci.present) {
      map['kunci'] = Variable<String>(kunci.value);
    }
    if (nilai.present) {
      map['nilai'] = Variable<String>(nilai.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PengaturanAplikasiCompanion(')
          ..write('kunci: $kunci, ')
          ..write('nilai: $nilai, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BlokLahanTable blokLahan = $BlokLahanTable(this);
  late final $AktivitasPerawatanTable aktivitasPerawatan =
      $AktivitasPerawatanTable(this);
  late final $DetailMaterialTable detailMaterial = $DetailMaterialTable(this);
  late final $JadwalRotasiTable jadwalRotasi = $JadwalRotasiTable(this);
  late final $RotasiPanenTable rotasiPanen = $RotasiPanenTable(this);
  late final $LogPanenTable logPanen = $LogPanenTable(this);
  late final $PotonganPanenTable potonganPanen = $PotonganPanenTable(this);
  late final $PanenBlokTable panenBlok = $PanenBlokTable(this);
  late final $CatatanBebasTable catatanBebas = $CatatanBebasTable(this);
  late final $CatatanTabunganTable catatanTabungan = $CatatanTabunganTable(
    this,
  );
  late final $PengaturanAplikasiTable pengaturanAplikasi =
      $PengaturanAplikasiTable(this);
  late final BlokLahanDao blokLahanDao = BlokLahanDao(this as AppDatabase);
  late final PerawatanDao perawatanDao = PerawatanDao(this as AppDatabase);
  late final PanenDao panenDao = PanenDao(this as AppDatabase);
  late final CatatanDao catatanDao = CatatanDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    blokLahan,
    aktivitasPerawatan,
    detailMaterial,
    jadwalRotasi,
    rotasiPanen,
    logPanen,
    potonganPanen,
    panenBlok,
    catatanBebas,
    catatanTabungan,
    pengaturanAplikasi,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'blok_lahan',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('aktivitas_perawatan', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'aktivitas_perawatan',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('detail_material', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'blok_lahan',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('jadwal_rotasi', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'blok_lahan',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('log_panen', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rotasi_panen',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('log_panen', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'log_panen',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('potongan_panen', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'log_panen',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('panen_blok', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'blok_lahan',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('panen_blok', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'blok_lahan',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('catatan_bebas', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$BlokLahanTableCreateCompanionBuilder = BlokLahanCompanion Function({
  Value<int> id,
  required String namaBlok,
  required double luasHektar,
  required int jumlahPokok,
  required int tahunTanam,
  Value<DateTime> createdAt,
});
typedef $$BlokLahanTableUpdateCompanionBuilder = BlokLahanCompanion Function({
  Value<int> id,
  Value<String> namaBlok,
  Value<double> luasHektar,
  Value<int> jumlahPokok,
  Value<int> tahunTanam,
  Value<DateTime> createdAt,
});

final class $$BlokLahanTableReferences
    extends BaseReferences<_$AppDatabase, $BlokLahanTable, BlokLahanData> {
  $$BlokLahanTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $AktivitasPerawatanTable,
    List<AktivitasPerawatanData>
  >
  _aktivitasPerawatanRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.aktivitasPerawatan,
        aliasName: 'blok_lahan__id__aktivitas_perawatan__blok_id',
      );

  $$AktivitasPerawatanTableProcessedTableManager get aktivitasPerawatanRefs {
    final manager = $$AktivitasPerawatanTableTableManager(
      $_db,
      $_db.aktivitasPerawatan,
    ).filter((f) => f.blokId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _aktivitasPerawatanRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$JadwalRotasiTable, List<JadwalRotasiData>>
  _jadwalRotasiRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.jadwalRotasi,
    aliasName: 'blok_lahan__id__jadwal_rotasi__blok_id',
  );

  $$JadwalRotasiTableProcessedTableManager get jadwalRotasiRefs {
    final manager = $$JadwalRotasiTableTableManager(
      $_db,
      $_db.jadwalRotasi,
    ).filter((f) => f.blokId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_jadwalRotasiRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LogPanenTable, List<LogPanenData>>
  _logPanenRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.logPanen,
    aliasName: 'blok_lahan__id__log_panen__blok_id',
  );

  $$LogPanenTableProcessedTableManager get logPanenRefs {
    final manager = $$LogPanenTableTableManager(
      $_db,
      $_db.logPanen,
    ).filter((f) => f.blokId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_logPanenRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PanenBlokTable, List<PanenBlokData>>
  _panenBlokRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.panenBlok,
    aliasName: 'blok_lahan__id__panen_blok__blok_id',
  );

  $$PanenBlokTableProcessedTableManager get panenBlokRefs {
    final manager = $$PanenBlokTableTableManager(
      $_db,
      $_db.panenBlok,
    ).filter((f) => f.blokId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_panenBlokRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CatatanBebasTable, List<CatatanBebasData>>
  _catatanBebasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.catatanBebas,
    aliasName: 'blok_lahan__id__catatan_bebas__blok_id',
  );

  $$CatatanBebasTableProcessedTableManager get catatanBebasRefs {
    final manager = $$CatatanBebasTableTableManager(
      $_db,
      $_db.catatanBebas,
    ).filter((f) => f.blokId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_catatanBebasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BlokLahanTableFilterComposer
    extends Composer<_$AppDatabase, $BlokLahanTable> {
  $$BlokLahanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaBlok => $composableBuilder(
    column: $table.namaBlok,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get luasHektar => $composableBuilder(
    column: $table.luasHektar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jumlahPokok => $composableBuilder(
    column: $table.jumlahPokok,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tahunTanam => $composableBuilder(
    column: $table.tahunTanam,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> aktivitasPerawatanRefs(
    Expression<bool> Function($$AktivitasPerawatanTableFilterComposer f) f,
  ) {
    final $$AktivitasPerawatanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aktivitasPerawatan,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AktivitasPerawatanTableFilterComposer(
            $db: $db,
            $table: $db.aktivitasPerawatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> jadwalRotasiRefs(
    Expression<bool> Function($$JadwalRotasiTableFilterComposer f) f,
  ) {
    final $$JadwalRotasiTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.jadwalRotasi,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JadwalRotasiTableFilterComposer(
            $db: $db,
            $table: $db.jadwalRotasi,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> logPanenRefs(
    Expression<bool> Function($$LogPanenTableFilterComposer f) f,
  ) {
    final $$LogPanenTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableFilterComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> panenBlokRefs(
    Expression<bool> Function($$PanenBlokTableFilterComposer f) f,
  ) {
    final $$PanenBlokTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.panenBlok,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PanenBlokTableFilterComposer(
            $db: $db,
            $table: $db.panenBlok,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> catatanBebasRefs(
    Expression<bool> Function($$CatatanBebasTableFilterComposer f) f,
  ) {
    final $$CatatanBebasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catatanBebas,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatatanBebasTableFilterComposer(
            $db: $db,
            $table: $db.catatanBebas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BlokLahanTableOrderingComposer
    extends Composer<_$AppDatabase, $BlokLahanTable> {
  $$BlokLahanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaBlok => $composableBuilder(
    column: $table.namaBlok,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get luasHektar => $composableBuilder(
    column: $table.luasHektar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jumlahPokok => $composableBuilder(
    column: $table.jumlahPokok,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tahunTanam => $composableBuilder(
    column: $table.tahunTanam,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BlokLahanTableAnnotationComposer
    extends Composer<_$AppDatabase, $BlokLahanTable> {
  $$BlokLahanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namaBlok =>
      $composableBuilder(column: $table.namaBlok, builder: (column) => column);

  GeneratedColumn<double> get luasHektar => $composableBuilder(
    column: $table.luasHektar,
    builder: (column) => column,
  );

  GeneratedColumn<int> get jumlahPokok => $composableBuilder(
    column: $table.jumlahPokok,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tahunTanam => $composableBuilder(
    column: $table.tahunTanam,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> aktivitasPerawatanRefs<T extends Object>(
    Expression<T> Function($$AktivitasPerawatanTableAnnotationComposer a) f,
  ) {
    final $$AktivitasPerawatanTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.aktivitasPerawatan,
          getReferencedColumn: (t) => t.blokId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AktivitasPerawatanTableAnnotationComposer(
                $db: $db,
                $table: $db.aktivitasPerawatan,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> jadwalRotasiRefs<T extends Object>(
    Expression<T> Function($$JadwalRotasiTableAnnotationComposer a) f,
  ) {
    final $$JadwalRotasiTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.jadwalRotasi,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JadwalRotasiTableAnnotationComposer(
            $db: $db,
            $table: $db.jadwalRotasi,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> logPanenRefs<T extends Object>(
    Expression<T> Function($$LogPanenTableAnnotationComposer a) f,
  ) {
    final $$LogPanenTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableAnnotationComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> panenBlokRefs<T extends Object>(
    Expression<T> Function($$PanenBlokTableAnnotationComposer a) f,
  ) {
    final $$PanenBlokTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.panenBlok,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PanenBlokTableAnnotationComposer(
            $db: $db,
            $table: $db.panenBlok,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> catatanBebasRefs<T extends Object>(
    Expression<T> Function($$CatatanBebasTableAnnotationComposer a) f,
  ) {
    final $$CatatanBebasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catatanBebas,
      getReferencedColumn: (t) => t.blokId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatatanBebasTableAnnotationComposer(
            $db: $db,
            $table: $db.catatanBebas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BlokLahanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BlokLahanTable,
          BlokLahanData,
          $$BlokLahanTableFilterComposer,
          $$BlokLahanTableOrderingComposer,
          $$BlokLahanTableAnnotationComposer,
          $$BlokLahanTableCreateCompanionBuilder,
          $$BlokLahanTableUpdateCompanionBuilder,
          (BlokLahanData, $$BlokLahanTableReferences),
          BlokLahanData,
          PrefetchHooks Function({
            bool aktivitasPerawatanRefs,
            bool jadwalRotasiRefs,
            bool logPanenRefs,
            bool panenBlokRefs,
            bool catatanBebasRefs,
          })
        > {
  $$BlokLahanTableTableManager(_$AppDatabase db, $BlokLahanTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlokLahanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlokLahanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlokLahanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> namaBlok = const Value.absent(),
                Value<double> luasHektar = const Value.absent(),
                Value<int> jumlahPokok = const Value.absent(),
                Value<int> tahunTanam = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BlokLahanCompanion(
                id: id,
                namaBlok: namaBlok,
                luasHektar: luasHektar,
                jumlahPokok: jumlahPokok,
                tahunTanam: tahunTanam,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String namaBlok,
                required double luasHektar,
                required int jumlahPokok,
                required int tahunTanam,
                Value<DateTime> createdAt = const Value.absent(),
              }) => BlokLahanCompanion.insert(
                id: id,
                namaBlok: namaBlok,
                luasHektar: luasHektar,
                jumlahPokok: jumlahPokok,
                tahunTanam: tahunTanam,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BlokLahanTable, BlokLahanData>(table),
                  $$BlokLahanTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                aktivitasPerawatanRefs = false,
                jadwalRotasiRefs = false,
                logPanenRefs = false,
                panenBlokRefs = false,
                catatanBebasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (aktivitasPerawatanRefs) db.aktivitasPerawatan,
                    if (jadwalRotasiRefs) db.jadwalRotasi,
                    if (logPanenRefs) db.logPanen,
                    if (panenBlokRefs) db.panenBlok,
                    if (catatanBebasRefs) db.catatanBebas,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (aktivitasPerawatanRefs)
                        await $_getPrefetchedDataByColumns<
                          BlokLahanData,
                          $BlokLahanTable,
                          AktivitasPerawatanData,
                          $AktivitasPerawatanTable
                        >(
                          currentTable: table,
                          referencedTable: $$BlokLahanTableReferences
                              ._aktivitasPerawatanRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BlokLahanTableReferences(
                                db,
                                table,
                                p0,
                              ).aktivitasPerawatanRefs,
                          currentColumn: 'id',
                          referencedColumn: 'blok_id',
                          typedResults: items,
                        ),
                      if (jadwalRotasiRefs)
                        await $_getPrefetchedDataByColumns<
                          BlokLahanData,
                          $BlokLahanTable,
                          JadwalRotasiData,
                          $JadwalRotasiTable
                        >(
                          currentTable: table,
                          referencedTable: $$BlokLahanTableReferences
                              ._jadwalRotasiRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BlokLahanTableReferences(
                                db,
                                table,
                                p0,
                              ).jadwalRotasiRefs,
                          currentColumn: 'id',
                          referencedColumn: 'blok_id',
                          typedResults: items,
                        ),
                      if (logPanenRefs)
                        await $_getPrefetchedDataByColumns<
                          BlokLahanData,
                          $BlokLahanTable,
                          LogPanenData,
                          $LogPanenTable
                        >(
                          currentTable: table,
                          referencedTable: $$BlokLahanTableReferences
                              ._logPanenRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BlokLahanTableReferences(
                                db,
                                table,
                                p0,
                              ).logPanenRefs,
                          currentColumn: 'id',
                          referencedColumn: 'blok_id',
                          typedResults: items,
                        ),
                      if (panenBlokRefs)
                        await $_getPrefetchedDataByColumns<
                          BlokLahanData,
                          $BlokLahanTable,
                          PanenBlokData,
                          $PanenBlokTable
                        >(
                          currentTable: table,
                          referencedTable: $$BlokLahanTableReferences
                              ._panenBlokRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BlokLahanTableReferences(
                                db,
                                table,
                                p0,
                              ).panenBlokRefs,
                          currentColumn: 'id',
                          referencedColumn: 'blok_id',
                          typedResults: items,
                        ),
                      if (catatanBebasRefs)
                        await $_getPrefetchedDataByColumns<
                          BlokLahanData,
                          $BlokLahanTable,
                          CatatanBebasData,
                          $CatatanBebasTable
                        >(
                          currentTable: table,
                          referencedTable: $$BlokLahanTableReferences
                              ._catatanBebasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BlokLahanTableReferences(
                                db,
                                table,
                                p0,
                              ).catatanBebasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'blok_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BlokLahanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BlokLahanTable,
      BlokLahanData,
      $$BlokLahanTableFilterComposer,
      $$BlokLahanTableOrderingComposer,
      $$BlokLahanTableAnnotationComposer,
      $$BlokLahanTableCreateCompanionBuilder,
      $$BlokLahanTableUpdateCompanionBuilder,
      (BlokLahanData, $$BlokLahanTableReferences),
      BlokLahanData,
      PrefetchHooks Function({
        bool aktivitasPerawatanRefs,
        bool jadwalRotasiRefs,
        bool logPanenRefs,
        bool panenBlokRefs,
        bool catatanBebasRefs,
      })
    >;
typedef $$AktivitasPerawatanTableCreateCompanionBuilder =
    AktivitasPerawatanCompanion Function({
      Value<int> id,
      required int blokId,
      required String kategori,
      required DateTime tanggal,
      required double biayaTenagaKerja,
      required double totalBiayaMaterial,
      Value<String?> catatan,
    });
typedef $$AktivitasPerawatanTableUpdateCompanionBuilder =
    AktivitasPerawatanCompanion Function({
      Value<int> id,
      Value<int> blokId,
      Value<String> kategori,
      Value<DateTime> tanggal,
      Value<double> biayaTenagaKerja,
      Value<double> totalBiayaMaterial,
      Value<String?> catatan,
    });

final class $$AktivitasPerawatanTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AktivitasPerawatanTable,
          AktivitasPerawatanData
        > {
  $$AktivitasPerawatanTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BlokLahanTable _blokIdTable(_$AppDatabase db) =>
      db.blokLahan.createAlias('aktivitas_perawatan__blok_id__blok_lahan__id');

  $$BlokLahanTableProcessedTableManager get blokId {
    final $_column = $_itemColumn<int>('blok_id')!;

    final manager = $$BlokLahanTableTableManager(
      $_db,
      $_db.blokLahan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_blokIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DetailMaterialTable, List<DetailMaterialData>>
  _detailMaterialRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.detailMaterial,
    aliasName: 'aktivitas_perawatan__id__detail_material__aktivitas_id',
  );

  $$DetailMaterialTableProcessedTableManager get detailMaterialRefs {
    final manager = $$DetailMaterialTableTableManager(
      $_db,
      $_db.detailMaterial,
    ).filter((f) => f.aktivitasId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_detailMaterialRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AktivitasPerawatanTableFilterComposer
    extends Composer<_$AppDatabase, $AktivitasPerawatanTable> {
  $$AktivitasPerawatanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get biayaTenagaKerja => $composableBuilder(
    column: $table.biayaTenagaKerja,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalBiayaMaterial => $composableBuilder(
    column: $table.totalBiayaMaterial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  $$BlokLahanTableFilterComposer get blokId {
    final $$BlokLahanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableFilterComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> detailMaterialRefs(
    Expression<bool> Function($$DetailMaterialTableFilterComposer f) f,
  ) {
    final $$DetailMaterialTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.detailMaterial,
      getReferencedColumn: (t) => t.aktivitasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DetailMaterialTableFilterComposer(
            $db: $db,
            $table: $db.detailMaterial,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AktivitasPerawatanTableOrderingComposer
    extends Composer<_$AppDatabase, $AktivitasPerawatanTable> {
  $$AktivitasPerawatanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get biayaTenagaKerja => $composableBuilder(
    column: $table.biayaTenagaKerja,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalBiayaMaterial => $composableBuilder(
    column: $table.totalBiayaMaterial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  $$BlokLahanTableOrderingComposer get blokId {
    final $$BlokLahanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableOrderingComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AktivitasPerawatanTableAnnotationComposer
    extends Composer<_$AppDatabase, $AktivitasPerawatanTable> {
  $$AktivitasPerawatanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<double> get biayaTenagaKerja => $composableBuilder(
    column: $table.biayaTenagaKerja,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalBiayaMaterial => $composableBuilder(
    column: $table.totalBiayaMaterial,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  $$BlokLahanTableAnnotationComposer get blokId {
    final $$BlokLahanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableAnnotationComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> detailMaterialRefs<T extends Object>(
    Expression<T> Function($$DetailMaterialTableAnnotationComposer a) f,
  ) {
    final $$DetailMaterialTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.detailMaterial,
      getReferencedColumn: (t) => t.aktivitasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DetailMaterialTableAnnotationComposer(
            $db: $db,
            $table: $db.detailMaterial,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AktivitasPerawatanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AktivitasPerawatanTable,
          AktivitasPerawatanData,
          $$AktivitasPerawatanTableFilterComposer,
          $$AktivitasPerawatanTableOrderingComposer,
          $$AktivitasPerawatanTableAnnotationComposer,
          $$AktivitasPerawatanTableCreateCompanionBuilder,
          $$AktivitasPerawatanTableUpdateCompanionBuilder,
          (AktivitasPerawatanData, $$AktivitasPerawatanTableReferences),
          AktivitasPerawatanData,
          PrefetchHooks Function({bool blokId, bool detailMaterialRefs})
        > {
  $$AktivitasPerawatanTableTableManager(
    _$AppDatabase db,
    $AktivitasPerawatanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AktivitasPerawatanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AktivitasPerawatanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AktivitasPerawatanTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> blokId = const Value.absent(),
                Value<String> kategori = const Value.absent(),
                Value<DateTime> tanggal = const Value.absent(),
                Value<double> biayaTenagaKerja = const Value.absent(),
                Value<double> totalBiayaMaterial = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
              }) => AktivitasPerawatanCompanion(
                id: id,
                blokId: blokId,
                kategori: kategori,
                tanggal: tanggal,
                biayaTenagaKerja: biayaTenagaKerja,
                totalBiayaMaterial: totalBiayaMaterial,
                catatan: catatan,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int blokId,
                required String kategori,
                required DateTime tanggal,
                required double biayaTenagaKerja,
                required double totalBiayaMaterial,
                Value<String?> catatan = const Value.absent(),
              }) => AktivitasPerawatanCompanion.insert(
                id: id,
                blokId: blokId,
                kategori: kategori,
                tanggal: tanggal,
                biayaTenagaKerja: biayaTenagaKerja,
                totalBiayaMaterial: totalBiayaMaterial,
                catatan: catatan,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AktivitasPerawatanTable, AktivitasPerawatanData>(
                    table,
                  ),
                  $$AktivitasPerawatanTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({blokId = false, detailMaterialRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (detailMaterialRefs) db.detailMaterial,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (blokId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.blokId,
                            referencedTable: $$AktivitasPerawatanTableReferences
                                ._blokIdTable(db),
                            referencedColumn:
                                $$AktivitasPerawatanTableReferences
                                    ._blokIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (detailMaterialRefs)
                        await $_getPrefetchedDataByColumns<
                          AktivitasPerawatanData,
                          $AktivitasPerawatanTable,
                          DetailMaterialData,
                          $DetailMaterialTable
                        >(
                          currentTable: table,
                          referencedTable: $$AktivitasPerawatanTableReferences
                              ._detailMaterialRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AktivitasPerawatanTableReferences(
                                db,
                                table,
                                p0,
                              ).detailMaterialRefs,
                          currentColumn: 'id',
                          referencedColumn: 'aktivitas_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AktivitasPerawatanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AktivitasPerawatanTable,
      AktivitasPerawatanData,
      $$AktivitasPerawatanTableFilterComposer,
      $$AktivitasPerawatanTableOrderingComposer,
      $$AktivitasPerawatanTableAnnotationComposer,
      $$AktivitasPerawatanTableCreateCompanionBuilder,
      $$AktivitasPerawatanTableUpdateCompanionBuilder,
      (AktivitasPerawatanData, $$AktivitasPerawatanTableReferences),
      AktivitasPerawatanData,
      PrefetchHooks Function({bool blokId, bool detailMaterialRefs})
    >;
typedef $$DetailMaterialTableCreateCompanionBuilder =
    DetailMaterialCompanion Function({
      Value<int> id,
      required int aktivitasId,
      required String namaBahan,
      Value<double?> dosisPerPokok,
      required double jumlahTotal,
      required String satuan,
      required double hargaSatuan,
    });
typedef $$DetailMaterialTableUpdateCompanionBuilder =
    DetailMaterialCompanion Function({
      Value<int> id,
      Value<int> aktivitasId,
      Value<String> namaBahan,
      Value<double?> dosisPerPokok,
      Value<double> jumlahTotal,
      Value<String> satuan,
      Value<double> hargaSatuan,
    });

final class $$DetailMaterialTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DetailMaterialTable,
          DetailMaterialData
        > {
  $$DetailMaterialTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AktivitasPerawatanTable _aktivitasIdTable(_$AppDatabase db) => db
      .aktivitasPerawatan
      .createAlias('detail_material__aktivitas_id__aktivitas_perawatan__id');

  $$AktivitasPerawatanTableProcessedTableManager get aktivitasId {
    final $_column = $_itemColumn<int>('aktivitas_id')!;

    final manager = $$AktivitasPerawatanTableTableManager(
      $_db,
      $_db.aktivitasPerawatan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_aktivitasIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DetailMaterialTableFilterComposer
    extends Composer<_$AppDatabase, $DetailMaterialTable> {
  $$DetailMaterialTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaBahan => $composableBuilder(
    column: $table.namaBahan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dosisPerPokok => $composableBuilder(
    column: $table.dosisPerPokok,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get jumlahTotal => $composableBuilder(
    column: $table.jumlahTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnFilters(column),
  );

  $$AktivitasPerawatanTableFilterComposer get aktivitasId {
    final $$AktivitasPerawatanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aktivitasId,
      referencedTable: $db.aktivitasPerawatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AktivitasPerawatanTableFilterComposer(
            $db: $db,
            $table: $db.aktivitasPerawatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetailMaterialTableOrderingComposer
    extends Composer<_$AppDatabase, $DetailMaterialTable> {
  $$DetailMaterialTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaBahan => $composableBuilder(
    column: $table.namaBahan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dosisPerPokok => $composableBuilder(
    column: $table.dosisPerPokok,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get jumlahTotal => $composableBuilder(
    column: $table.jumlahTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  $$AktivitasPerawatanTableOrderingComposer get aktivitasId {
    final $$AktivitasPerawatanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.aktivitasId,
      referencedTable: $db.aktivitasPerawatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AktivitasPerawatanTableOrderingComposer(
            $db: $db,
            $table: $db.aktivitasPerawatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetailMaterialTableAnnotationComposer
    extends Composer<_$AppDatabase, $DetailMaterialTable> {
  $$DetailMaterialTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namaBahan =>
      $composableBuilder(column: $table.namaBahan, builder: (column) => column);

  GeneratedColumn<double> get dosisPerPokok => $composableBuilder(
    column: $table.dosisPerPokok,
    builder: (column) => column,
  );

  GeneratedColumn<double> get jumlahTotal => $composableBuilder(
    column: $table.jumlahTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get satuan =>
      $composableBuilder(column: $table.satuan, builder: (column) => column);

  GeneratedColumn<double> get hargaSatuan => $composableBuilder(
    column: $table.hargaSatuan,
    builder: (column) => column,
  );

  $$AktivitasPerawatanTableAnnotationComposer get aktivitasId {
    final $$AktivitasPerawatanTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.aktivitasId,
          referencedTable: $db.aktivitasPerawatan,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AktivitasPerawatanTableAnnotationComposer(
                $db: $db,
                $table: $db.aktivitasPerawatan,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DetailMaterialTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DetailMaterialTable,
          DetailMaterialData,
          $$DetailMaterialTableFilterComposer,
          $$DetailMaterialTableOrderingComposer,
          $$DetailMaterialTableAnnotationComposer,
          $$DetailMaterialTableCreateCompanionBuilder,
          $$DetailMaterialTableUpdateCompanionBuilder,
          (DetailMaterialData, $$DetailMaterialTableReferences),
          DetailMaterialData,
          PrefetchHooks Function({bool aktivitasId})
        > {
  $$DetailMaterialTableTableManager(
    _$AppDatabase db,
    $DetailMaterialTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DetailMaterialTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DetailMaterialTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DetailMaterialTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> aktivitasId = const Value.absent(),
                Value<String> namaBahan = const Value.absent(),
                Value<double?> dosisPerPokok = const Value.absent(),
                Value<double> jumlahTotal = const Value.absent(),
                Value<String> satuan = const Value.absent(),
                Value<double> hargaSatuan = const Value.absent(),
              }) => DetailMaterialCompanion(
                id: id,
                aktivitasId: aktivitasId,
                namaBahan: namaBahan,
                dosisPerPokok: dosisPerPokok,
                jumlahTotal: jumlahTotal,
                satuan: satuan,
                hargaSatuan: hargaSatuan,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int aktivitasId,
                required String namaBahan,
                Value<double?> dosisPerPokok = const Value.absent(),
                required double jumlahTotal,
                required String satuan,
                required double hargaSatuan,
              }) => DetailMaterialCompanion.insert(
                id: id,
                aktivitasId: aktivitasId,
                namaBahan: namaBahan,
                dosisPerPokok: dosisPerPokok,
                jumlahTotal: jumlahTotal,
                satuan: satuan,
                hargaSatuan: hargaSatuan,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DetailMaterialTable, DetailMaterialData>(table),
                  $$DetailMaterialTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({aktivitasId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (aktivitasId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.aktivitasId,
                        referencedTable: $$DetailMaterialTableReferences
                            ._aktivitasIdTable(db),
                        referencedColumn: $$DetailMaterialTableReferences
                            ._aktivitasIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DetailMaterialTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DetailMaterialTable,
      DetailMaterialData,
      $$DetailMaterialTableFilterComposer,
      $$DetailMaterialTableOrderingComposer,
      $$DetailMaterialTableAnnotationComposer,
      $$DetailMaterialTableCreateCompanionBuilder,
      $$DetailMaterialTableUpdateCompanionBuilder,
      (DetailMaterialData, $$DetailMaterialTableReferences),
      DetailMaterialData,
      PrefetchHooks Function({bool aktivitasId})
    >;
typedef $$JadwalRotasiTableCreateCompanionBuilder =
    JadwalRotasiCompanion Function({
      Value<int> id,
      required int blokId,
      required String kategori,
      required int intervalHari,
      required DateTime tanggalTerakhir,
      required DateTime tanggalBerikutnya,
    });
typedef $$JadwalRotasiTableUpdateCompanionBuilder =
    JadwalRotasiCompanion Function({
      Value<int> id,
      Value<int> blokId,
      Value<String> kategori,
      Value<int> intervalHari,
      Value<DateTime> tanggalTerakhir,
      Value<DateTime> tanggalBerikutnya,
    });

final class $$JadwalRotasiTableReferences
    extends
        BaseReferences<_$AppDatabase, $JadwalRotasiTable, JadwalRotasiData> {
  $$JadwalRotasiTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BlokLahanTable _blokIdTable(_$AppDatabase db) =>
      db.blokLahan.createAlias('jadwal_rotasi__blok_id__blok_lahan__id');

  $$BlokLahanTableProcessedTableManager get blokId {
    final $_column = $_itemColumn<int>('blok_id')!;

    final manager = $$BlokLahanTableTableManager(
      $_db,
      $_db.blokLahan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_blokIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$JadwalRotasiTableFilterComposer
    extends Composer<_$AppDatabase, $JadwalRotasiTable> {
  $$JadwalRotasiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalHari => $composableBuilder(
    column: $table.intervalHari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalTerakhir => $composableBuilder(
    column: $table.tanggalTerakhir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalBerikutnya => $composableBuilder(
    column: $table.tanggalBerikutnya,
    builder: (column) => ColumnFilters(column),
  );

  $$BlokLahanTableFilterComposer get blokId {
    final $$BlokLahanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableFilterComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JadwalRotasiTableOrderingComposer
    extends Composer<_$AppDatabase, $JadwalRotasiTable> {
  $$JadwalRotasiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalHari => $composableBuilder(
    column: $table.intervalHari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalTerakhir => $composableBuilder(
    column: $table.tanggalTerakhir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalBerikutnya => $composableBuilder(
    column: $table.tanggalBerikutnya,
    builder: (column) => ColumnOrderings(column),
  );

  $$BlokLahanTableOrderingComposer get blokId {
    final $$BlokLahanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableOrderingComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JadwalRotasiTableAnnotationComposer
    extends Composer<_$AppDatabase, $JadwalRotasiTable> {
  $$JadwalRotasiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<int> get intervalHari => $composableBuilder(
    column: $table.intervalHari,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get tanggalTerakhir => $composableBuilder(
    column: $table.tanggalTerakhir,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get tanggalBerikutnya => $composableBuilder(
    column: $table.tanggalBerikutnya,
    builder: (column) => column,
  );

  $$BlokLahanTableAnnotationComposer get blokId {
    final $$BlokLahanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableAnnotationComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JadwalRotasiTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JadwalRotasiTable,
          JadwalRotasiData,
          $$JadwalRotasiTableFilterComposer,
          $$JadwalRotasiTableOrderingComposer,
          $$JadwalRotasiTableAnnotationComposer,
          $$JadwalRotasiTableCreateCompanionBuilder,
          $$JadwalRotasiTableUpdateCompanionBuilder,
          (JadwalRotasiData, $$JadwalRotasiTableReferences),
          JadwalRotasiData,
          PrefetchHooks Function({bool blokId})
        > {
  $$JadwalRotasiTableTableManager(_$AppDatabase db, $JadwalRotasiTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JadwalRotasiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JadwalRotasiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JadwalRotasiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> blokId = const Value.absent(),
                Value<String> kategori = const Value.absent(),
                Value<int> intervalHari = const Value.absent(),
                Value<DateTime> tanggalTerakhir = const Value.absent(),
                Value<DateTime> tanggalBerikutnya = const Value.absent(),
              }) => JadwalRotasiCompanion(
                id: id,
                blokId: blokId,
                kategori: kategori,
                intervalHari: intervalHari,
                tanggalTerakhir: tanggalTerakhir,
                tanggalBerikutnya: tanggalBerikutnya,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int blokId,
                required String kategori,
                required int intervalHari,
                required DateTime tanggalTerakhir,
                required DateTime tanggalBerikutnya,
              }) => JadwalRotasiCompanion.insert(
                id: id,
                blokId: blokId,
                kategori: kategori,
                intervalHari: intervalHari,
                tanggalTerakhir: tanggalTerakhir,
                tanggalBerikutnya: tanggalBerikutnya,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JadwalRotasiTable, JadwalRotasiData>(table),
                  $$JadwalRotasiTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({blokId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (blokId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.blokId,
                        referencedTable: $$JadwalRotasiTableReferences
                            ._blokIdTable(db),
                        referencedColumn: $$JadwalRotasiTableReferences
                            ._blokIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$JadwalRotasiTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JadwalRotasiTable,
      JadwalRotasiData,
      $$JadwalRotasiTableFilterComposer,
      $$JadwalRotasiTableOrderingComposer,
      $$JadwalRotasiTableAnnotationComposer,
      $$JadwalRotasiTableCreateCompanionBuilder,
      $$JadwalRotasiTableUpdateCompanionBuilder,
      (JadwalRotasiData, $$JadwalRotasiTableReferences),
      JadwalRotasiData,
      PrefetchHooks Function({bool blokId})
    >;
typedef $$RotasiPanenTableCreateCompanionBuilder =
    RotasiPanenCompanion Function({
      Value<int> id,
      required String nama,
      required DateTime tanggalMulai,
      Value<DateTime?> tanggalSelesai,
      Value<double> biayaTransport,
      Value<String?> catatan,
    });
typedef $$RotasiPanenTableUpdateCompanionBuilder =
    RotasiPanenCompanion Function({
      Value<int> id,
      Value<String> nama,
      Value<DateTime> tanggalMulai,
      Value<DateTime?> tanggalSelesai,
      Value<double> biayaTransport,
      Value<String?> catatan,
    });

final class $$RotasiPanenTableReferences
    extends BaseReferences<_$AppDatabase, $RotasiPanenTable, RotasiPanenData> {
  $$RotasiPanenTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LogPanenTable, List<LogPanenData>>
  _logPanenRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.logPanen,
    aliasName: 'rotasi_panen__id__log_panen__rotasi_id',
  );

  $$LogPanenTableProcessedTableManager get logPanenRefs {
    final manager = $$LogPanenTableTableManager(
      $_db,
      $_db.logPanen,
    ).filter((f) => f.rotasiId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_logPanenRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RotasiPanenTableFilterComposer
    extends Composer<_$AppDatabase, $RotasiPanenTable> {
  $$RotasiPanenTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalMulai => $composableBuilder(
    column: $table.tanggalMulai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalSelesai => $composableBuilder(
    column: $table.tanggalSelesai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get biayaTransport => $composableBuilder(
    column: $table.biayaTransport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> logPanenRefs(
    Expression<bool> Function($$LogPanenTableFilterComposer f) f,
  ) {
    final $$LogPanenTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.rotasiId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableFilterComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RotasiPanenTableOrderingComposer
    extends Composer<_$AppDatabase, $RotasiPanenTable> {
  $$RotasiPanenTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalMulai => $composableBuilder(
    column: $table.tanggalMulai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalSelesai => $composableBuilder(
    column: $table.tanggalSelesai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get biayaTransport => $composableBuilder(
    column: $table.biayaTransport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RotasiPanenTableAnnotationComposer
    extends Composer<_$AppDatabase, $RotasiPanenTable> {
  $$RotasiPanenTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggalMulai => $composableBuilder(
    column: $table.tanggalMulai,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get tanggalSelesai => $composableBuilder(
    column: $table.tanggalSelesai,
    builder: (column) => column,
  );

  GeneratedColumn<double> get biayaTransport => $composableBuilder(
    column: $table.biayaTransport,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  Expression<T> logPanenRefs<T extends Object>(
    Expression<T> Function($$LogPanenTableAnnotationComposer a) f,
  ) {
    final $$LogPanenTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.rotasiId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableAnnotationComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RotasiPanenTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RotasiPanenTable,
          RotasiPanenData,
          $$RotasiPanenTableFilterComposer,
          $$RotasiPanenTableOrderingComposer,
          $$RotasiPanenTableAnnotationComposer,
          $$RotasiPanenTableCreateCompanionBuilder,
          $$RotasiPanenTableUpdateCompanionBuilder,
          (RotasiPanenData, $$RotasiPanenTableReferences),
          RotasiPanenData,
          PrefetchHooks Function({bool logPanenRefs})
        > {
  $$RotasiPanenTableTableManager(_$AppDatabase db, $RotasiPanenTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RotasiPanenTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RotasiPanenTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RotasiPanenTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<DateTime> tanggalMulai = const Value.absent(),
                Value<DateTime?> tanggalSelesai = const Value.absent(),
                Value<double> biayaTransport = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
              }) => RotasiPanenCompanion(
                id: id,
                nama: nama,
                tanggalMulai: tanggalMulai,
                tanggalSelesai: tanggalSelesai,
                biayaTransport: biayaTransport,
                catatan: catatan,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nama,
                required DateTime tanggalMulai,
                Value<DateTime?> tanggalSelesai = const Value.absent(),
                Value<double> biayaTransport = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
              }) => RotasiPanenCompanion.insert(
                id: id,
                nama: nama,
                tanggalMulai: tanggalMulai,
                tanggalSelesai: tanggalSelesai,
                biayaTransport: biayaTransport,
                catatan: catatan,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RotasiPanenTable, RotasiPanenData>(table),
                  $$RotasiPanenTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({logPanenRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (logPanenRefs) db.logPanen],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (logPanenRefs)
                    await $_getPrefetchedDataByColumns<
                      RotasiPanenData,
                      $RotasiPanenTable,
                      LogPanenData,
                      $LogPanenTable
                    >(
                      currentTable: table,
                      referencedTable: $$RotasiPanenTableReferences
                          ._logPanenRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RotasiPanenTableReferences(
                            db,
                            table,
                            p0,
                          ).logPanenRefs,
                      currentColumn: 'id',
                      referencedColumn: 'rotasi_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RotasiPanenTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RotasiPanenTable,
      RotasiPanenData,
      $$RotasiPanenTableFilterComposer,
      $$RotasiPanenTableOrderingComposer,
      $$RotasiPanenTableAnnotationComposer,
      $$RotasiPanenTableCreateCompanionBuilder,
      $$RotasiPanenTableUpdateCompanionBuilder,
      (RotasiPanenData, $$RotasiPanenTableReferences),
      RotasiPanenData,
      PrefetchHooks Function({bool logPanenRefs})
    >;
typedef $$LogPanenTableCreateCompanionBuilder = LogPanenCompanion Function({
  Value<int> id,
  required int blokId,
  Value<int?> rotasiId,
  required DateTime tanggal,
  required int jumlahJanjang,
  required double beratKg,
  Value<double> gradingPersen,
  required double hargaPerKg,
  required double biayaPanen,
  Value<double?> biayaPanenPerKg,
});
typedef $$LogPanenTableUpdateCompanionBuilder = LogPanenCompanion Function({
  Value<int> id,
  Value<int> blokId,
  Value<int?> rotasiId,
  Value<DateTime> tanggal,
  Value<int> jumlahJanjang,
  Value<double> beratKg,
  Value<double> gradingPersen,
  Value<double> hargaPerKg,
  Value<double> biayaPanen,
  Value<double?> biayaPanenPerKg,
});

final class $$LogPanenTableReferences
    extends BaseReferences<_$AppDatabase, $LogPanenTable, LogPanenData> {
  $$LogPanenTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BlokLahanTable _blokIdTable(_$AppDatabase db) =>
      db.blokLahan.createAlias('log_panen__blok_id__blok_lahan__id');

  $$BlokLahanTableProcessedTableManager get blokId {
    final $_column = $_itemColumn<int>('blok_id')!;

    final manager = $$BlokLahanTableTableManager(
      $_db,
      $_db.blokLahan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_blokIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RotasiPanenTable _rotasiIdTable(_$AppDatabase db) =>
      db.rotasiPanen.createAlias('log_panen__rotasi_id__rotasi_panen__id');

  $$RotasiPanenTableProcessedTableManager? get rotasiId {
    final $_column = $_itemColumn<int>('rotasi_id');
    if ($_column == null) return null;
    final manager = $$RotasiPanenTableTableManager(
      $_db,
      $_db.rotasiPanen,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rotasiIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PotonganPanenTable, List<PotonganPanenData>>
  _potonganPanenRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.potonganPanen,
    aliasName: 'log_panen__id__potongan_panen__panen_id',
  );

  $$PotonganPanenTableProcessedTableManager get potonganPanenRefs {
    final manager = $$PotonganPanenTableTableManager(
      $_db,
      $_db.potonganPanen,
    ).filter((f) => f.panenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_potonganPanenRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PanenBlokTable, List<PanenBlokData>>
  _panenBlokRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.panenBlok,
    aliasName: 'log_panen__id__panen_blok__panen_id',
  );

  $$PanenBlokTableProcessedTableManager get panenBlokRefs {
    final manager = $$PanenBlokTableTableManager(
      $_db,
      $_db.panenBlok,
    ).filter((f) => f.panenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_panenBlokRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LogPanenTableFilterComposer
    extends Composer<_$AppDatabase, $LogPanenTable> {
  $$LogPanenTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jumlahJanjang => $composableBuilder(
    column: $table.jumlahJanjang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gradingPersen => $composableBuilder(
    column: $table.gradingPersen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get biayaPanen => $composableBuilder(
    column: $table.biayaPanen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get biayaPanenPerKg => $composableBuilder(
    column: $table.biayaPanenPerKg,
    builder: (column) => ColumnFilters(column),
  );

  $$BlokLahanTableFilterComposer get blokId {
    final $$BlokLahanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableFilterComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RotasiPanenTableFilterComposer get rotasiId {
    final $$RotasiPanenTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rotasiId,
      referencedTable: $db.rotasiPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RotasiPanenTableFilterComposer(
            $db: $db,
            $table: $db.rotasiPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> potonganPanenRefs(
    Expression<bool> Function($$PotonganPanenTableFilterComposer f) f,
  ) {
    final $$PotonganPanenTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.potonganPanen,
      getReferencedColumn: (t) => t.panenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PotonganPanenTableFilterComposer(
            $db: $db,
            $table: $db.potonganPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> panenBlokRefs(
    Expression<bool> Function($$PanenBlokTableFilterComposer f) f,
  ) {
    final $$PanenBlokTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.panenBlok,
      getReferencedColumn: (t) => t.panenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PanenBlokTableFilterComposer(
            $db: $db,
            $table: $db.panenBlok,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LogPanenTableOrderingComposer
    extends Composer<_$AppDatabase, $LogPanenTable> {
  $$LogPanenTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jumlahJanjang => $composableBuilder(
    column: $table.jumlahJanjang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gradingPersen => $composableBuilder(
    column: $table.gradingPersen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get biayaPanen => $composableBuilder(
    column: $table.biayaPanen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get biayaPanenPerKg => $composableBuilder(
    column: $table.biayaPanenPerKg,
    builder: (column) => ColumnOrderings(column),
  );

  $$BlokLahanTableOrderingComposer get blokId {
    final $$BlokLahanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableOrderingComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RotasiPanenTableOrderingComposer get rotasiId {
    final $$RotasiPanenTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rotasiId,
      referencedTable: $db.rotasiPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RotasiPanenTableOrderingComposer(
            $db: $db,
            $table: $db.rotasiPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LogPanenTableAnnotationComposer
    extends Composer<_$AppDatabase, $LogPanenTable> {
  $$LogPanenTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<int> get jumlahJanjang => $composableBuilder(
    column: $table.jumlahJanjang,
    builder: (column) => column,
  );

  GeneratedColumn<double> get beratKg =>
      $composableBuilder(column: $table.beratKg, builder: (column) => column);

  GeneratedColumn<double> get gradingPersen => $composableBuilder(
    column: $table.gradingPersen,
    builder: (column) => column,
  );

  GeneratedColumn<double> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get biayaPanen => $composableBuilder(
    column: $table.biayaPanen,
    builder: (column) => column,
  );

  GeneratedColumn<double> get biayaPanenPerKg => $composableBuilder(
    column: $table.biayaPanenPerKg,
    builder: (column) => column,
  );

  $$BlokLahanTableAnnotationComposer get blokId {
    final $$BlokLahanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableAnnotationComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RotasiPanenTableAnnotationComposer get rotasiId {
    final $$RotasiPanenTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rotasiId,
      referencedTable: $db.rotasiPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RotasiPanenTableAnnotationComposer(
            $db: $db,
            $table: $db.rotasiPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> potonganPanenRefs<T extends Object>(
    Expression<T> Function($$PotonganPanenTableAnnotationComposer a) f,
  ) {
    final $$PotonganPanenTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.potonganPanen,
      getReferencedColumn: (t) => t.panenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PotonganPanenTableAnnotationComposer(
            $db: $db,
            $table: $db.potonganPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> panenBlokRefs<T extends Object>(
    Expression<T> Function($$PanenBlokTableAnnotationComposer a) f,
  ) {
    final $$PanenBlokTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.panenBlok,
      getReferencedColumn: (t) => t.panenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PanenBlokTableAnnotationComposer(
            $db: $db,
            $table: $db.panenBlok,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LogPanenTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LogPanenTable,
          LogPanenData,
          $$LogPanenTableFilterComposer,
          $$LogPanenTableOrderingComposer,
          $$LogPanenTableAnnotationComposer,
          $$LogPanenTableCreateCompanionBuilder,
          $$LogPanenTableUpdateCompanionBuilder,
          (LogPanenData, $$LogPanenTableReferences),
          LogPanenData,
          PrefetchHooks Function({
            bool blokId,
            bool rotasiId,
            bool potonganPanenRefs,
            bool panenBlokRefs,
          })
        > {
  $$LogPanenTableTableManager(_$AppDatabase db, $LogPanenTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogPanenTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogPanenTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogPanenTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> blokId = const Value.absent(),
                Value<int?> rotasiId = const Value.absent(),
                Value<DateTime> tanggal = const Value.absent(),
                Value<int> jumlahJanjang = const Value.absent(),
                Value<double> beratKg = const Value.absent(),
                Value<double> gradingPersen = const Value.absent(),
                Value<double> hargaPerKg = const Value.absent(),
                Value<double> biayaPanen = const Value.absent(),
                Value<double?> biayaPanenPerKg = const Value.absent(),
              }) => LogPanenCompanion(
                id: id,
                blokId: blokId,
                rotasiId: rotasiId,
                tanggal: tanggal,
                jumlahJanjang: jumlahJanjang,
                beratKg: beratKg,
                gradingPersen: gradingPersen,
                hargaPerKg: hargaPerKg,
                biayaPanen: biayaPanen,
                biayaPanenPerKg: biayaPanenPerKg,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int blokId,
                Value<int?> rotasiId = const Value.absent(),
                required DateTime tanggal,
                required int jumlahJanjang,
                required double beratKg,
                Value<double> gradingPersen = const Value.absent(),
                required double hargaPerKg,
                required double biayaPanen,
                Value<double?> biayaPanenPerKg = const Value.absent(),
              }) => LogPanenCompanion.insert(
                id: id,
                blokId: blokId,
                rotasiId: rotasiId,
                tanggal: tanggal,
                jumlahJanjang: jumlahJanjang,
                beratKg: beratKg,
                gradingPersen: gradingPersen,
                hargaPerKg: hargaPerKg,
                biayaPanen: biayaPanen,
                biayaPanenPerKg: biayaPanenPerKg,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LogPanenTable, LogPanenData>(table),
                  $$LogPanenTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                blokId = false,
                rotasiId = false,
                potonganPanenRefs = false,
                panenBlokRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (potonganPanenRefs) db.potonganPanen,
                    if (panenBlokRefs) db.panenBlok,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (blokId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.blokId,
                            referencedTable: $$LogPanenTableReferences
                                ._blokIdTable(db),
                            referencedColumn: $$LogPanenTableReferences
                                ._blokIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (rotasiId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.rotasiId,
                            referencedTable: $$LogPanenTableReferences
                                ._rotasiIdTable(db),
                            referencedColumn: $$LogPanenTableReferences
                                ._rotasiIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (potonganPanenRefs)
                        await $_getPrefetchedDataByColumns<
                          LogPanenData,
                          $LogPanenTable,
                          PotonganPanenData,
                          $PotonganPanenTable
                        >(
                          currentTable: table,
                          referencedTable: $$LogPanenTableReferences
                              ._potonganPanenRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LogPanenTableReferences(
                                db,
                                table,
                                p0,
                              ).potonganPanenRefs,
                          currentColumn: 'id',
                          referencedColumn: 'panen_id',
                          typedResults: items,
                        ),
                      if (panenBlokRefs)
                        await $_getPrefetchedDataByColumns<
                          LogPanenData,
                          $LogPanenTable,
                          PanenBlokData,
                          $PanenBlokTable
                        >(
                          currentTable: table,
                          referencedTable: $$LogPanenTableReferences
                              ._panenBlokRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LogPanenTableReferences(
                                db,
                                table,
                                p0,
                              ).panenBlokRefs,
                          currentColumn: 'id',
                          referencedColumn: 'panen_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LogPanenTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LogPanenTable,
      LogPanenData,
      $$LogPanenTableFilterComposer,
      $$LogPanenTableOrderingComposer,
      $$LogPanenTableAnnotationComposer,
      $$LogPanenTableCreateCompanionBuilder,
      $$LogPanenTableUpdateCompanionBuilder,
      (LogPanenData, $$LogPanenTableReferences),
      LogPanenData,
      PrefetchHooks Function({
        bool blokId,
        bool rotasiId,
        bool potonganPanenRefs,
        bool panenBlokRefs,
      })
    >;
typedef $$PotonganPanenTableCreateCompanionBuilder =
    PotonganPanenCompanion Function({
      Value<int> id,
      required int panenId,
      required String nama,
      required String jenis,
      required double nilai,
    });
typedef $$PotonganPanenTableUpdateCompanionBuilder =
    PotonganPanenCompanion Function({
      Value<int> id,
      Value<int> panenId,
      Value<String> nama,
      Value<String> jenis,
      Value<double> nilai,
    });

final class $$PotonganPanenTableReferences
    extends
        BaseReferences<_$AppDatabase, $PotonganPanenTable, PotonganPanenData> {
  $$PotonganPanenTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LogPanenTable _panenIdTable(_$AppDatabase db) =>
      db.logPanen.createAlias('potongan_panen__panen_id__log_panen__id');

  $$LogPanenTableProcessedTableManager get panenId {
    final $_column = $_itemColumn<int>('panen_id')!;

    final manager = $$LogPanenTableTableManager(
      $_db,
      $_db.logPanen,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_panenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PotonganPanenTableFilterComposer
    extends Composer<_$AppDatabase, $PotonganPanenTable> {
  $$PotonganPanenTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnFilters(column),
  );

  $$LogPanenTableFilterComposer get panenId {
    final $$LogPanenTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.panenId,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableFilterComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PotonganPanenTableOrderingComposer
    extends Composer<_$AppDatabase, $PotonganPanenTable> {
  $$PotonganPanenTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnOrderings(column),
  );

  $$LogPanenTableOrderingComposer get panenId {
    final $$LogPanenTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.panenId,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableOrderingComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PotonganPanenTableAnnotationComposer
    extends Composer<_$AppDatabase, $PotonganPanenTable> {
  $$PotonganPanenTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<double> get nilai =>
      $composableBuilder(column: $table.nilai, builder: (column) => column);

  $$LogPanenTableAnnotationComposer get panenId {
    final $$LogPanenTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.panenId,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableAnnotationComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PotonganPanenTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PotonganPanenTable,
          PotonganPanenData,
          $$PotonganPanenTableFilterComposer,
          $$PotonganPanenTableOrderingComposer,
          $$PotonganPanenTableAnnotationComposer,
          $$PotonganPanenTableCreateCompanionBuilder,
          $$PotonganPanenTableUpdateCompanionBuilder,
          (PotonganPanenData, $$PotonganPanenTableReferences),
          PotonganPanenData,
          PrefetchHooks Function({bool panenId})
        > {
  $$PotonganPanenTableTableManager(_$AppDatabase db, $PotonganPanenTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PotonganPanenTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PotonganPanenTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PotonganPanenTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> panenId = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<double> nilai = const Value.absent(),
              }) => PotonganPanenCompanion(
                id: id,
                panenId: panenId,
                nama: nama,
                jenis: jenis,
                nilai: nilai,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int panenId,
                required String nama,
                required String jenis,
                required double nilai,
              }) => PotonganPanenCompanion.insert(
                id: id,
                panenId: panenId,
                nama: nama,
                jenis: jenis,
                nilai: nilai,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PotonganPanenTable, PotonganPanenData>(table),
                  $$PotonganPanenTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({panenId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (panenId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.panenId,
                        referencedTable: $$PotonganPanenTableReferences
                            ._panenIdTable(db),
                        referencedColumn: $$PotonganPanenTableReferences
                            ._panenIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PotonganPanenTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PotonganPanenTable,
      PotonganPanenData,
      $$PotonganPanenTableFilterComposer,
      $$PotonganPanenTableOrderingComposer,
      $$PotonganPanenTableAnnotationComposer,
      $$PotonganPanenTableCreateCompanionBuilder,
      $$PotonganPanenTableUpdateCompanionBuilder,
      (PotonganPanenData, $$PotonganPanenTableReferences),
      PotonganPanenData,
      PrefetchHooks Function({bool panenId})
    >;
typedef $$PanenBlokTableCreateCompanionBuilder = PanenBlokCompanion Function({
  required int panenId,
  required int blokId,
  Value<int> rowid,
});
typedef $$PanenBlokTableUpdateCompanionBuilder = PanenBlokCompanion Function({
  Value<int> panenId,
  Value<int> blokId,
  Value<int> rowid,
});

final class $$PanenBlokTableReferences
    extends BaseReferences<_$AppDatabase, $PanenBlokTable, PanenBlokData> {
  $$PanenBlokTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LogPanenTable _panenIdTable(_$AppDatabase db) =>
      db.logPanen.createAlias('panen_blok__panen_id__log_panen__id');

  $$LogPanenTableProcessedTableManager get panenId {
    final $_column = $_itemColumn<int>('panen_id')!;

    final manager = $$LogPanenTableTableManager(
      $_db,
      $_db.logPanen,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_panenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BlokLahanTable _blokIdTable(_$AppDatabase db) =>
      db.blokLahan.createAlias('panen_blok__blok_id__blok_lahan__id');

  $$BlokLahanTableProcessedTableManager get blokId {
    final $_column = $_itemColumn<int>('blok_id')!;

    final manager = $$BlokLahanTableTableManager(
      $_db,
      $_db.blokLahan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_blokIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PanenBlokTableFilterComposer
    extends Composer<_$AppDatabase, $PanenBlokTable> {
  $$PanenBlokTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$LogPanenTableFilterComposer get panenId {
    final $$LogPanenTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.panenId,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableFilterComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BlokLahanTableFilterComposer get blokId {
    final $$BlokLahanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableFilterComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PanenBlokTableOrderingComposer
    extends Composer<_$AppDatabase, $PanenBlokTable> {
  $$PanenBlokTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$LogPanenTableOrderingComposer get panenId {
    final $$LogPanenTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.panenId,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableOrderingComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BlokLahanTableOrderingComposer get blokId {
    final $$BlokLahanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableOrderingComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PanenBlokTableAnnotationComposer
    extends Composer<_$AppDatabase, $PanenBlokTable> {
  $$PanenBlokTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$LogPanenTableAnnotationComposer get panenId {
    final $$LogPanenTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.panenId,
      referencedTable: $db.logPanen,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogPanenTableAnnotationComposer(
            $db: $db,
            $table: $db.logPanen,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BlokLahanTableAnnotationComposer get blokId {
    final $$BlokLahanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableAnnotationComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PanenBlokTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PanenBlokTable,
          PanenBlokData,
          $$PanenBlokTableFilterComposer,
          $$PanenBlokTableOrderingComposer,
          $$PanenBlokTableAnnotationComposer,
          $$PanenBlokTableCreateCompanionBuilder,
          $$PanenBlokTableUpdateCompanionBuilder,
          (PanenBlokData, $$PanenBlokTableReferences),
          PanenBlokData,
          PrefetchHooks Function({bool panenId, bool blokId})
        > {
  $$PanenBlokTableTableManager(_$AppDatabase db, $PanenBlokTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PanenBlokTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PanenBlokTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PanenBlokTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> panenId = const Value.absent(),
                Value<int> blokId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PanenBlokCompanion(
                panenId: panenId,
                blokId: blokId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int panenId,
                required int blokId,
                Value<int> rowid = const Value.absent(),
              }) => PanenBlokCompanion.insert(
                panenId: panenId,
                blokId: blokId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PanenBlokTable, PanenBlokData>(table),
                  $$PanenBlokTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({panenId = false, blokId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (panenId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.panenId,
                        referencedTable: $$PanenBlokTableReferences
                            ._panenIdTable(db),
                        referencedColumn: $$PanenBlokTableReferences
                            ._panenIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (blokId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.blokId,
                        referencedTable: $$PanenBlokTableReferences
                            ._blokIdTable(db),
                        referencedColumn: $$PanenBlokTableReferences
                            ._blokIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PanenBlokTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PanenBlokTable,
      PanenBlokData,
      $$PanenBlokTableFilterComposer,
      $$PanenBlokTableOrderingComposer,
      $$PanenBlokTableAnnotationComposer,
      $$PanenBlokTableCreateCompanionBuilder,
      $$PanenBlokTableUpdateCompanionBuilder,
      (PanenBlokData, $$PanenBlokTableReferences),
      PanenBlokData,
      PrefetchHooks Function({bool panenId, bool blokId})
    >;
typedef $$CatatanBebasTableCreateCompanionBuilder =
    CatatanBebasCompanion Function({
      Value<int> id,
      Value<String> judul,
      required String isi,
      Value<int?> blokId,
      Value<bool> disematkan,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$CatatanBebasTableUpdateCompanionBuilder =
    CatatanBebasCompanion Function({
      Value<int> id,
      Value<String> judul,
      Value<String> isi,
      Value<int?> blokId,
      Value<bool> disematkan,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CatatanBebasTableReferences
    extends
        BaseReferences<_$AppDatabase, $CatatanBebasTable, CatatanBebasData> {
  $$CatatanBebasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BlokLahanTable _blokIdTable(_$AppDatabase db) =>
      db.blokLahan.createAlias('catatan_bebas__blok_id__blok_lahan__id');

  $$BlokLahanTableProcessedTableManager? get blokId {
    final $_column = $_itemColumn<int>('blok_id');
    if ($_column == null) return null;
    final manager = $$BlokLahanTableTableManager(
      $_db,
      $_db.blokLahan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_blokIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CatatanBebasTableFilterComposer
    extends Composer<_$AppDatabase, $CatatanBebasTable> {
  $$CatatanBebasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get disematkan => $composableBuilder(
    column: $table.disematkan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$BlokLahanTableFilterComposer get blokId {
    final $$BlokLahanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableFilterComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatatanBebasTableOrderingComposer
    extends Composer<_$AppDatabase, $CatatanBebasTable> {
  $$CatatanBebasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get disematkan => $composableBuilder(
    column: $table.disematkan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$BlokLahanTableOrderingComposer get blokId {
    final $$BlokLahanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableOrderingComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatatanBebasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatatanBebasTable> {
  $$CatatanBebasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get judul =>
      $composableBuilder(column: $table.judul, builder: (column) => column);

  GeneratedColumn<String> get isi =>
      $composableBuilder(column: $table.isi, builder: (column) => column);

  GeneratedColumn<bool> get disematkan => $composableBuilder(
    column: $table.disematkan,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$BlokLahanTableAnnotationComposer get blokId {
    final $$BlokLahanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.blokId,
      referencedTable: $db.blokLahan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BlokLahanTableAnnotationComposer(
            $db: $db,
            $table: $db.blokLahan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatatanBebasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatatanBebasTable,
          CatatanBebasData,
          $$CatatanBebasTableFilterComposer,
          $$CatatanBebasTableOrderingComposer,
          $$CatatanBebasTableAnnotationComposer,
          $$CatatanBebasTableCreateCompanionBuilder,
          $$CatatanBebasTableUpdateCompanionBuilder,
          (CatatanBebasData, $$CatatanBebasTableReferences),
          CatatanBebasData,
          PrefetchHooks Function({bool blokId})
        > {
  $$CatatanBebasTableTableManager(_$AppDatabase db, $CatatanBebasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatatanBebasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatatanBebasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatatanBebasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> judul = const Value.absent(),
                Value<String> isi = const Value.absent(),
                Value<int?> blokId = const Value.absent(),
                Value<bool> disematkan = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CatatanBebasCompanion(
                id: id,
                judul: judul,
                isi: isi,
                blokId: blokId,
                disematkan: disematkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> judul = const Value.absent(),
                required String isi,
                Value<int?> blokId = const Value.absent(),
                Value<bool> disematkan = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CatatanBebasCompanion.insert(
                id: id,
                judul: judul,
                isi: isi,
                blokId: blokId,
                disematkan: disematkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatatanBebasTable, CatatanBebasData>(table),
                  $$CatatanBebasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({blokId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (blokId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.blokId,
                        referencedTable: $$CatatanBebasTableReferences
                            ._blokIdTable(db),
                        referencedColumn: $$CatatanBebasTableReferences
                            ._blokIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CatatanBebasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatatanBebasTable,
      CatatanBebasData,
      $$CatatanBebasTableFilterComposer,
      $$CatatanBebasTableOrderingComposer,
      $$CatatanBebasTableAnnotationComposer,
      $$CatatanBebasTableCreateCompanionBuilder,
      $$CatatanBebasTableUpdateCompanionBuilder,
      (CatatanBebasData, $$CatatanBebasTableReferences),
      CatatanBebasData,
      PrefetchHooks Function({bool blokId})
    >;
typedef $$CatatanTabunganTableCreateCompanionBuilder =
    CatatanTabunganCompanion Function({
      Value<int> id,
      required String jenis,
      required double nominal,
      required DateTime tanggal,
      Value<String> keterangan,
      Value<String?> catatan,
      Value<DateTime> createdAt,
    });
typedef $$CatatanTabunganTableUpdateCompanionBuilder =
    CatatanTabunganCompanion Function({
      Value<int> id,
      Value<String> jenis,
      Value<double> nominal,
      Value<DateTime> tanggal,
      Value<String> keterangan,
      Value<String?> catatan,
      Value<DateTime> createdAt,
    });

class $$CatatanTabunganTableFilterComposer
    extends Composer<_$AppDatabase, $CatatanTabunganTable> {
  $$CatatanTabunganTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatatanTabunganTableOrderingComposer
    extends Composer<_$AppDatabase, $CatatanTabunganTable> {
  $$CatatanTabunganTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatatanTabunganTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatatanTabunganTable> {
  $$CatatanTabunganTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<double> get nominal =>
      $composableBuilder(column: $table.nominal, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CatatanTabunganTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatatanTabunganTable,
          CatatanTabunganData,
          $$CatatanTabunganTableFilterComposer,
          $$CatatanTabunganTableOrderingComposer,
          $$CatatanTabunganTableAnnotationComposer,
          $$CatatanTabunganTableCreateCompanionBuilder,
          $$CatatanTabunganTableUpdateCompanionBuilder,
          (
            CatatanTabunganData,
            BaseReferences<
              _$AppDatabase,
              $CatatanTabunganTable,
              CatatanTabunganData
            >,
          ),
          CatatanTabunganData,
          PrefetchHooks Function()
        > {
  $$CatatanTabunganTableTableManager(
    _$AppDatabase db,
    $CatatanTabunganTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatatanTabunganTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatatanTabunganTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatatanTabunganTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<double> nominal = const Value.absent(),
                Value<DateTime> tanggal = const Value.absent(),
                Value<String> keterangan = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CatatanTabunganCompanion(
                id: id,
                jenis: jenis,
                nominal: nominal,
                tanggal: tanggal,
                keterangan: keterangan,
                catatan: catatan,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String jenis,
                required double nominal,
                required DateTime tanggal,
                Value<String> keterangan = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CatatanTabunganCompanion.insert(
                id: id,
                jenis: jenis,
                nominal: nominal,
                tanggal: tanggal,
                keterangan: keterangan,
                catatan: catatan,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatatanTabunganTable, CatatanTabunganData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CatatanTabunganTable,
                    CatatanTabunganData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatatanTabunganTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatatanTabunganTable,
      CatatanTabunganData,
      $$CatatanTabunganTableFilterComposer,
      $$CatatanTabunganTableOrderingComposer,
      $$CatatanTabunganTableAnnotationComposer,
      $$CatatanTabunganTableCreateCompanionBuilder,
      $$CatatanTabunganTableUpdateCompanionBuilder,
      (
        CatatanTabunganData,
        BaseReferences<
          _$AppDatabase,
          $CatatanTabunganTable,
          CatatanTabunganData
        >,
      ),
      CatatanTabunganData,
      PrefetchHooks Function()
    >;
typedef $$PengaturanAplikasiTableCreateCompanionBuilder =
    PengaturanAplikasiCompanion Function({
      required String kunci,
      required String nilai,
      Value<int> rowid,
    });
typedef $$PengaturanAplikasiTableUpdateCompanionBuilder =
    PengaturanAplikasiCompanion Function({
      Value<String> kunci,
      Value<String> nilai,
      Value<int> rowid,
    });

class $$PengaturanAplikasiTableFilterComposer
    extends Composer<_$AppDatabase, $PengaturanAplikasiTable> {
  $$PengaturanAplikasiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kunci => $composableBuilder(
    column: $table.kunci,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PengaturanAplikasiTableOrderingComposer
    extends Composer<_$AppDatabase, $PengaturanAplikasiTable> {
  $$PengaturanAplikasiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kunci => $composableBuilder(
    column: $table.kunci,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PengaturanAplikasiTableAnnotationComposer
    extends Composer<_$AppDatabase, $PengaturanAplikasiTable> {
  $$PengaturanAplikasiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kunci =>
      $composableBuilder(column: $table.kunci, builder: (column) => column);

  GeneratedColumn<String> get nilai =>
      $composableBuilder(column: $table.nilai, builder: (column) => column);
}

class $$PengaturanAplikasiTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PengaturanAplikasiTable,
          PengaturanAplikasiData,
          $$PengaturanAplikasiTableFilterComposer,
          $$PengaturanAplikasiTableOrderingComposer,
          $$PengaturanAplikasiTableAnnotationComposer,
          $$PengaturanAplikasiTableCreateCompanionBuilder,
          $$PengaturanAplikasiTableUpdateCompanionBuilder,
          (
            PengaturanAplikasiData,
            BaseReferences<
              _$AppDatabase,
              $PengaturanAplikasiTable,
              PengaturanAplikasiData
            >,
          ),
          PengaturanAplikasiData,
          PrefetchHooks Function()
        > {
  $$PengaturanAplikasiTableTableManager(
    _$AppDatabase db,
    $PengaturanAplikasiTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PengaturanAplikasiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PengaturanAplikasiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PengaturanAplikasiTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> kunci = const Value.absent(),
                Value<String> nilai = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengaturanAplikasiCompanion(
                kunci: kunci,
                nilai: nilai,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kunci,
                required String nilai,
                Value<int> rowid = const Value.absent(),
              }) => PengaturanAplikasiCompanion.insert(
                kunci: kunci,
                nilai: nilai,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PengaturanAplikasiTable, PengaturanAplikasiData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PengaturanAplikasiTable,
                    PengaturanAplikasiData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PengaturanAplikasiTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PengaturanAplikasiTable,
      PengaturanAplikasiData,
      $$PengaturanAplikasiTableFilterComposer,
      $$PengaturanAplikasiTableOrderingComposer,
      $$PengaturanAplikasiTableAnnotationComposer,
      $$PengaturanAplikasiTableCreateCompanionBuilder,
      $$PengaturanAplikasiTableUpdateCompanionBuilder,
      (
        PengaturanAplikasiData,
        BaseReferences<
          _$AppDatabase,
          $PengaturanAplikasiTable,
          PengaturanAplikasiData
        >,
      ),
      PengaturanAplikasiData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BlokLahanTableTableManager get blokLahan =>
      $$BlokLahanTableTableManager(_db, _db.blokLahan);
  $$AktivitasPerawatanTableTableManager get aktivitasPerawatan =>
      $$AktivitasPerawatanTableTableManager(_db, _db.aktivitasPerawatan);
  $$DetailMaterialTableTableManager get detailMaterial =>
      $$DetailMaterialTableTableManager(_db, _db.detailMaterial);
  $$JadwalRotasiTableTableManager get jadwalRotasi =>
      $$JadwalRotasiTableTableManager(_db, _db.jadwalRotasi);
  $$RotasiPanenTableTableManager get rotasiPanen =>
      $$RotasiPanenTableTableManager(_db, _db.rotasiPanen);
  $$LogPanenTableTableManager get logPanen =>
      $$LogPanenTableTableManager(_db, _db.logPanen);
  $$PotonganPanenTableTableManager get potonganPanen =>
      $$PotonganPanenTableTableManager(_db, _db.potonganPanen);
  $$PanenBlokTableTableManager get panenBlok =>
      $$PanenBlokTableTableManager(_db, _db.panenBlok);
  $$CatatanBebasTableTableManager get catatanBebas =>
      $$CatatanBebasTableTableManager(_db, _db.catatanBebas);
  $$CatatanTabunganTableTableManager get catatanTabungan =>
      $$CatatanTabunganTableTableManager(_db, _db.catatanTabungan);
  $$PengaturanAplikasiTableTableManager get pengaturanAplikasi =>
      $$PengaturanAplikasiTableTableManager(_db, _db.pengaturanAplikasi);
}
