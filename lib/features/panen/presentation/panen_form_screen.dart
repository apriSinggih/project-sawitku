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

class PanenFormScreen extends ConsumerStatefulWidget {
  const PanenFormScreen({super.key, this.blokAwal, this.panen});

  final BlokKebun? blokAwal;
  final CatatanPanen? panen;

  @override
  ConsumerState<PanenFormScreen> createState() => _PanenFormScreenState();
}

class _PanenFormScreenState extends ConsumerState<PanenFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _janjang = TextEditingController();
  final _berat = TextEditingController();
  final _harga = TextEditingController();
  final _biaya = TextEditingController();
  late final TextEditingController _tanggalTeks;
  late DateTime _tanggal;
  int? _blokId;
  bool _menyimpan = false;

  bool get _modeEdit => widget.panen != null;

  @override
  void initState() {
    super.initState();
    final panen = widget.panen;
    if (panen != null) {
      _blokId = panen.blokId;
      _tanggal = dateOnly(panen.tanggal);
      _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
      _janjang.text = '${panen.jumlahJanjang}';
      _berat.text = formatAngkaInput(panen.beratKg);
      _harga.text = formatAngkaInput(panen.hargaPerKg);
      if (panen.biayaPanen > 0) {
        _biaya.text = formatAngkaInput(panen.biayaPanen);
      }
    } else {
      _tanggal = dateOnly(DateTime.now());
      _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
      _blokId = widget.blokAwal?.id;
    }
  }

  @override
  void dispose() {
    _janjang.dispose();
    _berat.dispose();
    _harga.dispose();
    _biaya.dispose();
    _tanggalTeks.dispose();
    super.dispose();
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
  double get _hargaKg => parseAngka(_harga.text, anggapTitikRibuan: true) ?? 0;
  double get _biayaPanen =>
      parseAngka(_biaya.text, anggapTitikRibuan: true) ?? 0;
  int get _jumlahJanjang => parseBulat(_janjang.text) ?? 0;

  double get _pendapatan => _beratKg * _hargaKg;
  double get _profit => _pendapatan - _biayaPanen;
  double get _bjr => _jumlahJanjang > 0 ? _beratKg / _jumlahJanjang : 0;

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    final blok = ref.read(daftarBlokProvider).value ?? const <BlokKebun>[];
    final blokId = _blokId;
    if (blokId == null || !blok.any((item) => item.id == blokId)) {
      showAppSnackBar(
        context,
        'Pilih blok lahan terlebih dahulu',
        isError: true,
      );
      return;
    }

    setState(() => _menyimpan = true);
    try {
      final dao = ref.read(appDatabaseProvider).panenDao;
      if (_modeEdit) {
        await dao.updatePanen(
          LogPanenData(
            id: widget.panen!.id,
            blokId: blokId,
            tanggal: _tanggal,
            jumlahJanjang: _jumlahJanjang,
            beratKg: _beratKg,
            hargaPerKg: _hargaKg,
            biayaPanen: _biayaPanen,
          ),
        );
      } else {
        await dao.insertPanen(
          LogPanenCompanion.insert(
            blokId: blokId,
            tanggal: _tanggal,
            jumlahJanjang: _jumlahJanjang,
            beratKg: _beratKg,
            hargaPerKg: _hargaKg,
            biayaPanen: _biayaPanen,
          ),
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
    final blokIdTerpilih = blok.any((item) => item.id == _blokId)
        ? _blokId
        : null;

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
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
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
                      else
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
                          onChanged: (value) => setState(() => _blokId = value),
                          validator: (value) =>
                              value == null ? 'Pilih blok lahan' : null,
                        ),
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
                              label: 'Berat timbangan',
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
                              suffix: 'Rp',
                            ),
                          ),
                        ),
                      ],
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
                    Row(
                      children: [
                        Expanded(
                          child: _RingkasanItem(
                            label: 'BJR',
                            value: _bjr,
                            formatter: (v) => '${formatAngka(v)} kg',
                          ),
                        ),
                        Expanded(
                          child: _RingkasanItem(
                            label: 'Tonase',
                            value: _beratKg / 1000,
                            formatter: (v) => '${formatAngka(v)} ton',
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
    );
  }
}

class _RingkasanItem extends StatelessWidget {
  const _RingkasanItem({
    required this.label,
    required this.value,
    required this.formatter,
    this.highlight = false,
  });

  final String label;
  final double value;
  final String Function(double) formatter;
  final bool highlight;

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
            color: highlight ? const Color(0xFFF0BE7C) : Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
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
