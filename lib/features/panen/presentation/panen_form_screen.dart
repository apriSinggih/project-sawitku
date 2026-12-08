import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_dropdown.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../../blok_lahan/presentation/blok_form_screen.dart';
import '../../blok_lahan/providers/blok_providers.dart';
import '../providers/panen_providers.dart';

class PanenFormScreen extends ConsumerStatefulWidget {
  const PanenFormScreen({super.key, this.blokAwal, this.panen});

  final BlokKebun? blokAwal;
  final CatatanPanen? panen;

  @override
  ConsumerState<PanenFormScreen> createState() => _PanenFormScreenState();
}

class _PanenFormScreenState extends ConsumerState<PanenFormScreen> {
  static const _presetGrading = <double>[0, 2, 3, 4, 5, 6];
  static const _presetPotongan = <({String nama, JenisPotonganPanen jenis})>[
    (nama: 'Potongan Air', jenis: JenisPotonganPanen.kg),
    (nama: 'Tangkai Panjang', jenis: JenisPotonganPanen.kg),
    (nama: 'Sampah / Kotoran', jenis: JenisPotonganPanen.persen),
    (nama: 'Uang Timbang', jenis: JenisPotonganPanen.rupiah),
    (nama: 'Bongkar Muat', jenis: JenisPotonganPanen.rupiah),
  ];

  final _formKey = GlobalKey<FormState>();
  final _janjang = TextEditingController();
  final _berat = TextEditingController();
  final _grading = TextEditingController();
  final _harga = TextEditingController();
  final _biaya = TextEditingController();
  final List<_PotonganDraft> _potonganList = [];
  late final TextEditingController _tanggalTeks;
  late DateTime _tanggal;
  bool _modeGabungan = false;
  bool _modeBiayaPerKg = true;
  final Set<int> _selectedBlokIds = {};
  int? _rotasiId;
  bool _menyimpan = false;

  bool get _modeEdit => widget.panen != null;

  @override
  void initState() {
    super.initState();
    final panen = widget.panen;
    if (panen != null) {
      _selectedBlokIds.addAll(panen.semuaBlok.map((item) => item.id));
      _modeGabungan = panen.isGabungan;
      _rotasiId = panen.rotasiId;
      _tanggal = dateOnly(panen.tanggal);
      _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
      _janjang.text = '${panen.jumlahJanjang}';
      _berat.text = formatAngkaInput(panen.beratKg);
      if (panen.gradingPersen > 0) {
        _grading.text = formatAngkaInput(panen.gradingPersen);
      }
      _harga.text = formatAngkaInput(panen.hargaPerKg);
      if (panen.biayaPanenPerKg != null) {
        _modeBiayaPerKg = true;
        if (panen.biayaPanenPerKg! > 0) {
          _biaya.text = formatAngkaInput(panen.biayaPanenPerKg!);
        }
      } else if (panen.biayaPanen > 0) {
        _modeBiayaPerKg = false;
        _biaya.text = formatAngkaInput(panen.biayaPanen);
      } else {
        _modeBiayaPerKg = true;
      }
      for (final item in panen.potonganLain) {
        _potonganList.add(
          _PotonganDraft(
            nama: item.nama,
            jenis: item.jenis,
            nilai: item.nilai > 0 ? formatAngkaInput(item.nilai) : '',
          ),
        );
      }
    } else {
      _tanggal = dateOnly(DateTime.now());
      _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
      if (widget.blokAwal != null) {
        _selectedBlokIds.add(widget.blokAwal!.id);
      }
    }
  }

  @override
  void dispose() {
    _janjang.dispose();
    _berat.dispose();
    _grading.dispose();
    _harga.dispose();
    _biaya.dispose();
    _tanggalTeks.dispose();
    for (final draft in _potonganList) {
      draft.dispose();
    }
    super.dispose();
  }

  void _tambahPotongan({
    String nama = '',
    JenisPotonganPanen jenis = JenisPotonganPanen.kg,
  }) {
    setState(() {
      _potonganList.add(_PotonganDraft(nama: nama, jenis: jenis));
    });
  }

  void _hapusPotongan(int index) {
    final removed = _potonganList.removeAt(index);
    setState(() {});
    removed.dispose();
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      helpText: 'Pilih tanggal panen',
    );
    if (picked == null) return;
    setState(() {
      _tanggal = dateOnly(picked);
      _tanggalTeks.text = formatTanggal(_tanggal);
    });
  }

  double get _beratKg => parseAngka(_berat.text, anggapTitikRibuan: true) ?? 0;
  double get _gradingPersen =>
      (parseAngka(_grading.text) ?? 0).clamp(0, 100).toDouble();
  double get _potonganGradingKg => _beratKg * (_gradingPersen / 100);
  double get _beratSetelahGradingKg =>
      (_beratKg - _potonganGradingKg).clamp(0, double.infinity).toDouble();
  double get _totalPotonganBeratLainKg {
    final basis = _beratSetelahGradingKg;
    return _potonganList.fold<double>(
      0,
      (sum, draft) => sum + draft.toItem().hitungPotonganBeratKg(basis),
    );
  }

  double get _beratNett2Kg =>
      (_beratSetelahGradingKg - _totalPotonganBeratLainKg)
          .clamp(0, double.infinity)
          .toDouble();
  double get _hargaKg => parseAngka(_harga.text, anggapTitikRibuan: true) ?? 0;
  double get _biayaInput =>
      parseAngka(_biaya.text, anggapTitikRibuan: true) ?? 0;
  double get _biayaPanen =>
      _modeBiayaPerKg ? _biayaInput * _beratKg : _biayaInput;
  double? get _biayaPanenPerKg =>
      (_modeBiayaPerKg && _biayaInput > 0) ? _biayaInput : null;
  int get _jumlahJanjang => parseBulat(_janjang.text) ?? 0;

  void _setModeBiayaPerKg(bool perKg) {
    if (_modeBiayaPerKg == perKg) return;
    final inputSekarang = _biayaInput;
    final beratSekarang = _beratKg;
    setState(() {
      if (inputSekarang > 0 && beratSekarang > 0) {
        final nilaiBaru = perKg
            ? inputSekarang / beratSekarang
            : inputSekarang * beratSekarang;
        _biaya.text = formatAngkaInput(nilaiBaru);
      }
      _modeBiayaPerKg = perKg;
    });
  }

  double get _pendapatanKotor => _beratNett2Kg * _hargaKg;
  double get _totalPotonganNominalRp => _potonganList.fold<double>(
    0,
    (sum, draft) => sum + draft.toItem().hitungPotonganNominalRp(),
  );
  double get _pendapatan => _pendapatanKotor - _totalPotonganNominalRp;
  double get _profit => _pendapatan - _biayaPanen;
  double get _bjr => _jumlahJanjang > 0 ? _beratKg / _jumlahJanjang : 0;

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    final blok = ref.read(daftarBlokProvider).value ?? const <BlokKebun>[];
    final validBlokIds = [
      for (final item in blok)
        if (_selectedBlokIds.contains(item.id)) item.id,
    ];
    if (validBlokIds.isEmpty) {
      showAppSnackBar(
        context,
        'Pilih blok lahan terlebih dahulu',
        isError: true,
      );
      return;
    }
    if (_modeGabungan && validBlokIds.length < 2) {
      showAppSnackBar(
        context,
        'Pilih minimal 2 blok untuk panen gabungan',
        isError: true,
      );
      return;
    }

    setState(() => _menyimpan = true);
    try {
      final dao = ref.read(appDatabaseProvider).panenDao;
      final primaryBlokId = validBlokIds.first;
      final potonganCompanions = _potonganList
          .map((draft) => draft.toItem())
          .where((item) => item.nama.isNotEmpty && item.nilai > 0)
          .map(
            (item) => PotonganPanenCompanion.insert(
              panenId: 0,
              nama: item.nama,
              jenis: item.jenis.kode,
              nilai: item.nilai,
            ),
          )
          .toList();

      if (_modeEdit) {
        await dao.perbaruiPanen(
          LogPanenData(
            id: widget.panen!.id,
            blokId: primaryBlokId,
            rotasiId: _rotasiId,
            tanggal: _tanggal,
            jumlahJanjang: _jumlahJanjang,
            beratKg: _beratKg,
            gradingPersen: _gradingPersen,
            hargaPerKg: _hargaKg,
            biayaPanen: _biayaPanen,
            biayaPanenPerKg: _biayaPanenPerKg,
          ),
          potonganCompanions,
          blokIds: validBlokIds,
        );
      } else {
        await dao.simpanPanen(
          LogPanenCompanion.insert(
            blokId: primaryBlokId,
            rotasiId: Value(_rotasiId),
            tanggal: _tanggal,
            jumlahJanjang: _jumlahJanjang,
            beratKg: _beratKg,
            gradingPersen: Value(_gradingPersen),
            hargaPerKg: _hargaKg,
            biayaPanen: _biayaPanen,
            biayaPanenPerKg: Value(_biayaPanenPerKg),
          ),
          potonganCompanions,
          blokIds: validBlokIds,
        );
      }
      if (!mounted) return;
      showAppSnackBar(
        context,
        _modeEdit
            ? 'Perubahan panen berhasil disimpan'
            : 'Catatan panen berhasil disimpan',
      );
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      showAppSnackBar(context, 'Gagal menyimpan panen: $error', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final blokAsync = ref.watch(daftarBlokProvider);
    final blok = blokAsync.value ?? const <BlokKebun>[];
    final rotasiList =
        ref.watch(rotasiPanenRawProvider).value ?? const <RotasiPanenItem>[];
    final rotasiIdTerpilih = rotasiList.any((item) => item.id == _rotasiId)
        ? _rotasiId
        : null;
    final validBlokTerpilih = [
      for (final item in blok)
        if (_selectedBlokIds.contains(item.id)) item,
    ];
    final blokIdTerpilih = validBlokTerpilih.isNotEmpty
        ? validBlokTerpilih.first.id
        : null;
    final totalLuasTerpilih = validBlokTerpilih.fold<double>(
      0,
      (sum, item) => sum + item.luasHektar,
    );

    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          title: _modeEdit ? 'Edit Panen' : 'Catat Panen',
          subtitle: 'Input janjang, berat timbangan, dan harga TBS',
        ),
        bottomNavigationBar: GlassBottomBarContainer(
          child: FilledButton.icon(
            onPressed: _menyimpan ? null : _simpan,
            icon: _menyimpan
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save_rounded, size: 18),
            label: Text(
              _menyimpan
                  ? 'Menyimpan...'
                  : (_modeEdit ? 'Simpan Perubahan' : 'Simpan Panen'),
            ),
          ),
        ),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              const SectionHeader(
                title: 'Detail Panen',
                subtitle: 'Blok dan tanggal pengambilan TBS',
              ),
              FadeSlideIn(
                child: GlassSurface(
                  tone: GlassTone.strong,
                  child: Column(
                    children: [
                      if (blok.isEmpty)
                        _PeringatanBlokKosong()
                      else ...[
                        Row(
                          children: [
                            Expanded(
                              child: _ModeBlokPill(
                                label: '1 Blok',
                                icon: Icons.forest_rounded,
                                selected: !_modeGabungan,
                                onTap: () {
                                  setState(() {
                                    _modeGabungan = false;
                                    if (_selectedBlokIds.length > 1) {
                                      final firstId =
                                          validBlokTerpilih.isNotEmpty
                                          ? validBlokTerpilih.first.id
                                          : _selectedBlokIds.first;
                                      _selectedBlokIds
                                        ..clear()
                                        ..add(firstId);
                                    }
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _ModeBlokPill(
                                label: 'Gabungan Blok',
                                icon: Icons.layers_rounded,
                                selected: _modeGabungan,
                                onTap: () =>
                                    setState(() => _modeGabungan = true),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (!_modeGabungan)
                          GlassSelectFormField<int>(
                            value: blokIdTerpilih,
                            label: 'Blok lahan',
                            hint: 'Pilih blok',
                            icon: Icons.forest_rounded,
                            sheetTitle: 'Pilih Blok Lahan',
                            sheetSubtitle: 'Area kebun tempat pengambilan TBS',
                            options: [
                              for (final item in blok)
                                GlassSelectOption<int>(
                                  value: item.id,
                                  label: item.namaBlok,
                                  subtitle:
                                      '${formatAngka(item.luasHektar)} ha • '
                                      '${formatAngka(item.jumlahPokok)} pokok',
                                  icon: Icons.forest_rounded,
                                ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                _selectedBlokIds.clear();
                                if (value != null) {
                                  _selectedBlokIds.add(value);
                                }
                              });
                            },
                            validator: (value) =>
                                value == null ? 'Pilih blok lahan' : null,
                          )
                        else if (blok.length < 2)
                          GlassSurface(
                            tone: GlassTone.warm,
                            showShadow: false,
                            padding: const EdgeInsets.all(12),
                            borderRadius: AppRadius.md,
                            child: const Text(
                              'Tambahkan minimal 2 blok lahan untuk mencatat '
                              'panen gabungan.',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                            ),
                          )
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final item in blok)
                                    _BlokGabunganChip(
                                      blok: item,
                                      selected: _selectedBlokIds.contains(
                                        item.id,
                                      ),
                                      onTap: () {
                                        setState(() {
                                          if (_selectedBlokIds.contains(
                                            item.id,
                                          )) {
                                            _selectedBlokIds.remove(item.id);
                                          } else {
                                            _selectedBlokIds.add(item.id);
                                          }
                                        });
                                      },
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                validBlokTerpilih.length >= 2
                                    ? '${validBlokTerpilih.length} blok dipilih '
                                          '• Total ${formatAngka(totalLuasTerpilih)} ha'
                                    : 'Pilih minimal 2 blok yang ditimbang '
                                          'bersamaan',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: validBlokTerpilih.length >= 2
                                      ? AppColors.primary
                                      : AppColors.accent,
                                ),
                              ),
                            ],
                          ),
                      ],
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _tanggalTeks,
                        readOnly: true,
                        onTap: _pilihTanggal,
                        decoration: fieldDecoration(
                          label: 'Tanggal panen',
                          icon: Icons.calendar_today_rounded,
                          suffixIcon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 18,
                          ),
                        ),
                      ),
                      if (rotasiList.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        GlassSelectFormField<int?>(
                          value: rotasiIdTerpilih,
                          label: 'Rotasi panen (opsional)',
                          hint: 'Tanpa rotasi',
                          icon: Icons.local_shipping_rounded,
                          sheetTitle: 'Pilih Rotasi Panen',
                          sheetSubtitle:
                              'Kelompokkan ke rotasi untuk berbagi biaya transport total',
                          options: [
                            const GlassSelectOption<int?>(
                              value: null,
                              label: 'Tanpa rotasi',
                              subtitle: 'Biaya transport tidak digabung ke rotasi',
                              icon: Icons.remove_circle_outline_rounded,
                            ),
                            for (final rotasi in rotasiList)
                              GlassSelectOption<int?>(
                                value: rotasi.id,
                                label: rotasi.nama,
                                subtitle:
                                    '${formatTanggalPendek(rotasi.tanggalMulai)} • '
                                    'Transport ${formatRupiah(rotasi.biayaTransport)}',
                                icon: Icons.local_shipping_rounded,
                              ),
                          ],
                          onChanged: (value) =>
                              setState(() => _rotasiId = value),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const SectionHeader(
                title: 'Hasil Timbangan',
                subtitle: 'Berat dan harga TBS saat panen',
              ),
              GlassSurface(
                tone: GlassTone.strong,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _janjang,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onChanged: (_) => setState(() {}),
                            decoration: fieldDecoration(
                              label: 'Jumlah janjang',
                              hint: '0',
                              suffix: 'janjang',
                            ),
                            validator: (value) {
                              final jumlah = parseBulat(value ?? '');
                              if (jumlah == null || jumlah <= 0) {
                                return 'Isi jumlah > 0';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _berat,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            onChanged: (_) => setState(() {}),
                            decoration: fieldDecoration(
                              label: 'Berat Nett 1',
                              hint: '0',
                              suffix: 'kg',
                            ),
                            validator: (value) {
                              final berat = parseAngka(
                                value ?? '',
                                anggapTitikRibuan: true,
                              );
                              if (berat == null || berat <= 0) {
                                return 'Isi berat > 0';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _grading,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      onChanged: (_) => setState(() {}),
                      decoration: fieldDecoration(
                        label: 'Grading (potongan)',
                        hint: '0',
                        suffix: '%',
                        icon: Icons.percent_rounded,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return null;
                        final angka = parseAngka(value);
                        if (angka == null || angka < 0 || angka >= 100) {
                          return 'Isi 0 - 99%';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Wrap(
                        spacing: 7,
                        runSpacing: 7,
                        children: [
                          for (final persen in _presetGrading)
                            _GradingPresetPill(
                              persen: persen,
                              selected: (_gradingPersen - persen).abs() < 0.01,
                              onTap: () {
                                setState(() {
                                  _grading.text = persen == 0
                                      ? ''
                                      : formatAngkaInput(persen);
                                });
                              },
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _harga,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            onChanged: (_) => setState(() {}),
                            decoration: fieldDecoration(
                              label: 'Harga TBS',
                              hint: '0',
                              suffix: 'Rp/kg',
                            ),
                            validator: (value) {
                              final harga = parseAngka(
                                value ?? '',
                                anggapTitikRibuan: true,
                              );
                              if (harga == null || harga <= 0) {
                                return 'Isi harga > 0';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _biaya,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            onChanged: (_) => setState(() {}),
                            decoration: fieldDecoration(
                              label: 'Biaya panen',
                              hint: '0',
                              suffix: _modeBiayaPerKg ? 'Rp/kg' : 'Rp',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Wrap(
                        spacing: 7,
                        runSpacing: 7,
                        children: [
                          _BiayaModePill(
                            label: 'Per kg (Nett 1)',
                            selected: _modeBiayaPerKg,
                            onTap: () => _setModeBiayaPerKg(true),
                          ),
                          _BiayaModePill(
                            label: 'Total (Rp)',
                            selected: !_modeBiayaPerKg,
                            onTap: () => _setModeBiayaPerKg(false),
                          ),
                        ],
                      ),
                    ),
                    if (_modeBiayaPerKg && _biayaInput > 0) ...[
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Total biaya panen: ${formatRupiah(_biayaPanen)} '
                          '(${formatAngka(_beratKg)} kg × '
                          '${formatRupiah(_biayaInput)}/kg)',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                    if (rotasiIdTerpilih != null) ...[
                      const SizedBox(height: 10),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Biaya transport dihitung total di rotasi panen terpilih.',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SectionHeader(
                title: 'Potongan Lain',
                subtitle: 'Opsional • setelah grading (kg/%) atau setelah Nett 2 (Rp)',
              ),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final preset in _presetPotongan)
                          ActionChip(
                            label: Text(
                              '+ ${preset.nama}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            visualDensity: VisualDensity.compact,
                            onPressed: () => _tambahPotongan(
                              nama: preset.nama,
                              jenis: preset.jenis,
                            ),
                          ),
                      ],
                    ),
                    if (_potonganList.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      for (var i = 0; i < _potonganList.length; i++) ...[
                        _PotonganEditor(
                          key: ObjectKey(_potonganList[i]),
                          draft: _potonganList[i],
                          beratSetelahGradingKg: _beratSetelahGradingKg,
                          onBerubah: () => setState(() {}),
                          onHapus: () => _hapusPotongan(i),
                        ),
                        if (i < _potonganList.length - 1)
                          const SizedBox(height: 10),
                      ],
                    ],
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => _tambahPotongan(),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('Tambah Potongan Lain'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const SectionHeader(
                title: 'Ringkasan',
                subtitle: 'Dihitung otomatis dari data di atas',
              ),
              GlassSurface(
                tone: GlassTone.dark,
                blur: true,
                borderRadius: AppRadius.xl,
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    if (_modeGabungan && validBlokTerpilih.length >= 2) ...[
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withValues(alpha: 0.24),
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                            border: Border.all(
                              color: const Color(
                                0xFFF0BE7C,
                              ).withValues(alpha: 0.45),
                            ),
                          ),
                          child: Text(
                            'Gabungan ${validBlokTerpilih.length} blok • '
                            '${formatAngka(totalLuasTerpilih)} ha',
                            style: const TextStyle(
                              color: Color(0xFFF7D4A1),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: _RingkasanItem(
                            label: 'Nett 1',
                            value: _beratKg,
                            formatter: (v) => '${formatAngka(v)} kg',
                          ),
                        ),
                        Expanded(
                          child: _RingkasanItem(
                            label: 'Grading (${formatAngka(_gradingPersen)}%)',
                            value: _potonganGradingKg,
                            formatter: (v) =>
                                v > 0 ? '-${formatAngka(v)} kg' : '0 kg',
                          ),
                        ),
                      ],
                    ),
                    AnimatedSize(
                      duration: AppMotion.reduceMotion(context)
                          ? Duration.zero
                          : AppMotion.fast,
                      curve: AppMotion.easeOut,
                      child: _totalPotonganBeratLainKg > 0
                          ? Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _RingkasanItem(
                                      label: 'Setelah grading',
                                      value: _beratSetelahGradingKg,
                                      formatter: (v) => '${formatAngka(v)} kg',
                                    ),
                                  ),
                                  Expanded(
                                    child: _RingkasanItem(
                                      label: 'Potongan berat lain',
                                      value: _totalPotonganBeratLainKg,
                                      formatter: (v) => '-${formatAngka(v)} kg',
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _RingkasanItem(
                            label: 'Nett 2 (Dibayar)',
                            value: _beratNett2Kg,
                            formatter: (v) => '${formatAngka(v)} kg',
                            accentColor: const Color(0xFFBCE4D5),
                          ),
                        ),
                        Expanded(
                          child: _RingkasanItem(
                            label: 'BJR • Tonase Nett 2',
                            value: _bjr,
                            formatter: (v) =>
                                '${formatAngka(v)} kg • ${formatAngka(_beratNett2Kg / 1000)} t',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Divider(
                      color: Colors.white.withValues(alpha: 0.16),
                      height: 1,
                    ),
                    const SizedBox(height: 14),
                    AnimatedSize(
                      duration: AppMotion.reduceMotion(context)
                          ? Duration.zero
                          : AppMotion.fast,
                      curve: AppMotion.easeOut,
                      child: _totalPotonganNominalRp > 0
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _RingkasanItem(
                                      label: 'Pendapatan kotor',
                                      value: _pendapatanKotor,
                                      formatter: formatRupiah,
                                    ),
                                  ),
                                  Expanded(
                                    child: _RingkasanItem(
                                      label: 'Potongan biaya lain',
                                      value: _totalPotonganNominalRp,
                                      formatter: (v) => '-${formatRupiah(v)}',
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _RingkasanItem(
                            label: 'Pendapatan',
                            value: _pendapatan,
                            formatter: formatRupiah,
                          ),
                        ),
                        Expanded(
                          child: _RingkasanItem(
                            label: 'Profit',
                            value: _profit,
                            formatter: formatRupiah,
                            highlight: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingkasanItem extends StatelessWidget {
  const _RingkasanItem({
    required this.label,
    required this.value,
    required this.formatter,
    this.highlight = false,
    this.accentColor,
  });

  final String label;
  final double value;
  final String Function(double) formatter;
  final bool highlight;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 3),
        AnimatedMetricText(
          value: value,
          formatter: formatter,
          style: TextStyle(
            color:
                accentColor ??
                (highlight ? const Color(0xFFF0BE7C) : Colors.white),
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _GradingPresetPill extends StatelessWidget {
  const _GradingPresetPill({
    required this.persen,
    required this.selected,
    required this.onTap,
  });

  final double persen;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppMotion.fast,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDark : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected ? AppColors.primaryDark : AppColors.border,
            ),
          ),
          child: Text(
            '${formatAngka(persen)}%',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _PotonganDraft {
  _PotonganDraft({
    String nama = '',
    this.jenis = JenisPotonganPanen.kg,
    String nilai = '',
  }) : nama = TextEditingController(text: nama),
       nilai = TextEditingController(text: nilai);

  final TextEditingController nama;
  JenisPotonganPanen jenis;
  final TextEditingController nilai;

  PotonganPanenItem toItem() => PotonganPanenItem(
    nama: nama.text.trim(),
    jenis: jenis,
    nilai:
        parseAngka(
          nilai.text,
          anggapTitikRibuan: jenis != JenisPotonganPanen.persen,
        ) ??
        0,
  );

  void dispose() {
    nama.dispose();
    nilai.dispose();
  }
}

class _PotonganEditor extends StatelessWidget {
  const _PotonganEditor({
    super.key,
    required this.draft,
    required this.beratSetelahGradingKg,
    required this.onBerubah,
    required this.onHapus,
  });

  final _PotonganDraft draft;
  final double beratSetelahGradingKg;
  final VoidCallback onBerubah;
  final VoidCallback onHapus;

  @override
  Widget build(BuildContext context) {
    final item = draft.toItem();
    final efekBerat = item.hitungPotonganBeratKg(beratSetelahGradingKg);
    final efekNominal = item.hitungPotonganNominalRp();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.glassSurface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: draft.nama,
                  onChanged: (_) => onBerubah(),
                  decoration: fieldDecoration(
                    label: 'Nama potongan',
                    hint: 'Contoh: Potongan Air / Uang Timbang',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Isi nama potongan';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                onPressed: onHapus,
                tooltip: 'Hapus potongan',
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  size: 20,
                  color: AppColors.danger,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 5,
                child: TextFormField(
                  controller: draft.nilai,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  onChanged: (_) => onBerubah(),
                  decoration: fieldDecoration(
                    label: 'Nilai potongan',
                    hint: '0',
                    suffix: draft.jenis.satuan,
                  ),
                  validator: (value) {
                    final parsed = parseAngka(
                      value ?? '',
                      anggapTitikRibuan:
                          draft.jenis != JenisPotonganPanen.persen,
                    );
                    if (parsed == null || parsed <= 0) {
                      return 'Isi > 0';
                    }
                    if (draft.jenis == JenisPotonganPanen.persen &&
                        parsed >= 100) {
                      return '< 100%';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 6,
                child: GlassSelectFormField<JenisPotonganPanen>(
                  value: draft.jenis,
                  label: 'Jenis',
                  sheetTitle: 'Pilih Jenis Potongan',
                  sheetSubtitle:
                      'Potong berat (setelah grading) atau nominal (setelah Nett 2)',
                  compact: true,
                  options: const [
                    GlassSelectOption(
                      value: JenisPotonganPanen.kg,
                      label: 'Berat (kg)',
                      subtitle: 'Mengurangi berat setelah grading (Nett 2)',
                      icon: Icons.scale_rounded,
                    ),
                    GlassSelectOption(
                      value: JenisPotonganPanen.persen,
                      label: 'Persen (%)',
                      subtitle: 'Persentase dari berat setelah grading',
                      icon: Icons.percent_rounded,
                    ),
                    GlassSelectOption(
                      value: JenisPotonganPanen.rupiah,
                      label: 'Nominal (Rp)',
                      subtitle: 'Mengurangi pendapatan setelah Nett 2',
                      icon: Icons.payments_outlined,
                    ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    draft.jenis = value;
                    onBerubah();
                  },
                ),
              ),
            ],
          ),
          if (item.nilai > 0) ...[
            const SizedBox(height: 8),
            Text(
              draft.jenis.isPotonganBerat
                  ? 'Setelah grading: -${formatAngka(efekBerat)} kg'
                  : 'Setelah Nett 2: -${formatRupiah(efekNominal)}',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BiayaModePill extends StatelessWidget {
  const _BiayaModePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppMotion.fast,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDark : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected ? AppColors.primaryDark : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeBlokPill extends StatelessWidget {
  const _ModeBlokPill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppMotion.fast,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDark : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: selected ? AppColors.primaryDark : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? Colors.white : AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BlokGabunganChip extends StatelessWidget {
  const _BlokGabunganChip({
    required this.blok,
    required this.selected,
    required this.onTap,
  });

  final BlokKebun blok;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppMotion.fast,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryLight : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 1.4 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 16,
                color: selected ? AppColors.primary : AppColors.textTertiary,
              ),
              const SizedBox(width: 6),
              Text(
                '${blok.namaBlok} (${formatAngka(blok.luasHektar)} ha)',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? AppColors.primaryDark
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PeringatanBlokKosong extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      tone: GlassTone.warm,
      showShadow: false,
      padding: const EdgeInsets.all(14),
      borderRadius: AppRadius.md,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Belum ada blok lahan',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tambahkan blok terlebih dahulu agar hasil panen bisa dicatat '
            'per area kebun.',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () => Navigator.of(
              context,
            ).push(SawitkuPageRoute<void>(builder: (_) => const BlokFormScreen())),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
              backgroundColor: AppColors.accent,
            ),
            icon: const Icon(Icons.add_rounded, size: 17),
            label: const Text('Tambah Blok'),
          ),
        ],
      ),
    );
  }
}
