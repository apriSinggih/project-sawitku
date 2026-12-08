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
import '../../../core/widgets/glass_widgets.dart';
import '../providers/panen_providers.dart';

class RotasiPanenFormScreen extends ConsumerStatefulWidget {
  const RotasiPanenFormScreen({super.key, this.rotasi});

  final RotasiPanenItem? rotasi;

  @override
  ConsumerState<RotasiPanenFormScreen> createState() =>
      _RotasiPanenFormScreenState();
}

class _RotasiPanenFormScreenState
    extends ConsumerState<RotasiPanenFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _biayaTransport = TextEditingController();
  final _catatan = TextEditingController();
  late final TextEditingController _tanggalMulaiTeks;
  late final TextEditingController _tanggalSelesaiTeks;
  late DateTime _tanggalMulai;
  DateTime? _tanggalSelesai;
  final Set<int> _selectedPanenIds = {};
  bool _menyimpan = false;

  bool get _modeEdit => widget.rotasi != null;

  @override
  void initState() {
    super.initState();
    final rotasi = widget.rotasi;
    if (rotasi != null) {
      _nama.text = rotasi.nama;
      if (rotasi.biayaTransport > 0) {
        _biayaTransport.text = formatAngkaInput(rotasi.biayaTransport);
      }
      _catatan.text = rotasi.catatan ?? '';
      _tanggalMulai = dateOnly(rotasi.tanggalMulai);
      _tanggalSelesai = rotasi.tanggalSelesai == null
          ? null
          : dateOnly(rotasi.tanggalSelesai!);
      _selectedPanenIds.addAll(rotasi.daftarPanen.map((item) => item.id));
    } else {
      _tanggalMulai = dateOnly(DateTime.now());
    }
    _tanggalMulaiTeks = TextEditingController(
      text: formatTanggal(_tanggalMulai),
    );
    _tanggalSelesaiTeks = TextEditingController(
      text: _tanggalSelesai == null ? '' : formatTanggal(_tanggalSelesai!),
    );
  }

  @override
  void dispose() {
    _nama.dispose();
    _biayaTransport.dispose();
    _catatan.dispose();
    _tanggalMulaiTeks.dispose();
    _tanggalSelesaiTeks.dispose();
    super.dispose();
  }

  double get _biayaTransportVal =>
      parseAngka(_biayaTransport.text, anggapTitikRibuan: true) ?? 0;

  Future<void> _pilihTanggalMulai() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalMulai,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      helpText: 'Pilih tanggal mulai rotasi',
    );
    if (picked == null) return;
    setState(() {
      _tanggalMulai = dateOnly(picked);
      _tanggalMulaiTeks.text = formatTanggal(_tanggalMulai);
      if (_tanggalSelesai != null && _tanggalSelesai!.isBefore(_tanggalMulai)) {
        _tanggalSelesai = _tanggalMulai;
        _tanggalSelesaiTeks.text = formatTanggal(_tanggalSelesai!);
      }
    });
  }

  Future<void> _pilihTanggalSelesai() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalSelesai ?? _tanggalMulai,
      firstDate: _tanggalMulai,
      lastDate: DateTime.now().add(const Duration(days: 60)),
      helpText: 'Pilih tanggal selesai rotasi',
    );
    if (picked == null) return;
    setState(() {
      _tanggalSelesai = dateOnly(picked);
      _tanggalSelesaiTeks.text = formatTanggal(_tanggalSelesai!);
    });
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _menyimpan = true);
    try {
      final dao = ref.read(appDatabaseProvider).panenDao;
      final nama = _nama.text.trim();
      final catatanRaw = _catatan.text.trim();
      final catatan = catatanRaw.isEmpty ? null : catatanRaw;
      final panenIds = _selectedPanenIds.toList();

      if (_modeEdit) {
        await dao.perbaruiRotasiPanen(
          RotasiPanenData(
            id: widget.rotasi!.id,
            nama: nama,
            tanggalMulai: _tanggalMulai,
            tanggalSelesai: _tanggalSelesai,
            biayaTransport: _biayaTransportVal,
            catatan: catatan,
          ),
          panenIds: panenIds,
        );
      } else {
        await dao.simpanRotasiPanen(
          RotasiPanenCompanion.insert(
            nama: nama,
            tanggalMulai: _tanggalMulai,
            tanggalSelesai: Value(_tanggalSelesai),
            biayaTransport: Value(_biayaTransportVal),
            catatan: Value(catatan),
          ),
          panenIds: panenIds,
        );
      }
      if (!mounted) return;
      showAppSnackBar(
        context,
        _modeEdit
            ? 'Rotasi panen berhasil diperbarui'
            : 'Rotasi panen berhasil disimpan',
      );
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      showAppSnackBar(context, 'Gagal menyimpan rotasi: $error', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final panenList = ref.watch(panenListProvider).value ?? const <CatatanPanen>[];
    final panenTerpilih = [
      for (final item in panenList)
        if (_selectedPanenIds.contains(item.id)) item,
    ];
    final preview = RotasiPanenItem(
      id: widget.rotasi?.id ?? 0,
      nama: _nama.text.trim().isEmpty ? 'Rotasi Panen' : _nama.text.trim(),
      tanggalMulai: _tanggalMulai,
      tanggalSelesai: _tanggalSelesai,
      biayaTransport: _biayaTransportVal,
      catatan: _catatan.text.trim(),
      daftarPanen: panenTerpilih,
    );

    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          title: _modeEdit ? 'Edit Rotasi Panen' : 'Buat Rotasi Panen',
          subtitle: 'Total biaya transport lintas blok dan tanggal',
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
                  : (_modeEdit ? 'Simpan Perubahan' : 'Simpan Rotasi'),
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
                  title: 'Detail Rotasi & Transport',
                  subtitle: 'Nama periode rotasi dan total ongkos angkutan',
                ),
                FadeSlideIn(
                  child: GlassSurface(
                    tone: GlassTone.strong,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nama,
                          onChanged: (_) => setState(() {}),
                          decoration: fieldDecoration(
                            label: 'Nama rotasi',
                            hint: 'Contoh: Rotasi 1 - Des 2026',
                            icon: Icons.local_shipping_rounded,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Isi nama rotasi panen';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _tanggalMulaiTeks,
                                readOnly: true,
                                onTap: _pilihTanggalMulai,
                                decoration: fieldDecoration(
                                  label: 'Tanggal mulai',
                                  icon: Icons.calendar_today_rounded,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                controller: _tanggalSelesaiTeks,
                                readOnly: true,
                                onTap: _pilihTanggalSelesai,
                                decoration: fieldDecoration(
                                  label: 'Tanggal selesai',
                                  hint: 'Opsional',
                                  suffixIcon: _tanggalSelesai != null
                                      ? IconButton(
                                          tooltip: 'Hapus tanggal selesai',
                                          onPressed: () {
                                            setState(() {
                                              _tanggalSelesai = null;
                                              _tanggalSelesaiTeks.clear();
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.close_rounded,
                                            size: 18,
                                          ),
                                        )
                                      : const Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          size: 18,
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _biayaTransport,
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
                            label: 'Biaya transport total',
                            hint: '0',
                            suffix: 'Rp',
                            icon: Icons.payments_outlined,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return null;
                            }
                            final parsed = parseAngka(
                              value,
                              anggapTitikRibuan: true,
                            );
                            if (parsed == null || parsed < 0) {
                              return 'Isi nominal >= 0';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _catatan,
                          maxLines: 2,
                          decoration: fieldDecoration(
                            label: 'Catatan (opsional)',
                            hint: 'Contoh: Truk engkel 2 rit ke PKS',
                            icon: Icons.notes_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                SectionHeader(
                  title: 'Catatan Panen dalam Rotasi',
                  subtitle: panenList.isEmpty
                      ? 'Belum ada catatan panen tersedia'
                      : '${panenTerpilih.length} dipilih • bisa lintas blok & tanggal',
                ),
                if (panenList.isEmpty)
                  const AppCard(
                    child: Text(
                      'Belum ada catatan panen. Anda bisa menyimpan rotasi ini '
                      'terlebih dahulu lalu memilihnya saat mencatat panen.',
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                else
                  AppCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        for (var i = 0; i < panenList.length; i++) ...[
                          _PanenRotasiCheckbox(
                            panen: panenList[i],
                            selected: _selectedPanenIds.contains(
                              panenList[i].id,
                            ),
                            rotasiSekarangId: widget.rotasi?.id,
                            onTap: () {
                              setState(() {
                                final id = panenList[i].id;
                                if (_selectedPanenIds.contains(id)) {
                                  _selectedPanenIds.remove(id);
                                } else {
                                  _selectedPanenIds.add(id);
                                }
                              });
                            },
                          ),
                          if (i < panenList.length - 1)
                            const SizedBox(height: 8),
                        ],
                      ],
                    ),
                  ),
                const SizedBox(height: 22),
                const SectionHeader(
                  title: 'Ringkasan Rotasi',
                  subtitle: 'Akumulasi seluruh panen terpilih dan transport total',
                ),
                GlassSurface(
                  tone: GlassTone.dark,
                  blur: true,
                  borderRadius: AppRadius.xl,
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${preview.daftarPanen.length} catatan panen • '
                        '${preview.semuaBlok.length} blok • '
                        '${preview.jumlahTanggalPanen} tanggal',
                        style: const TextStyle(
                          color: Color(0xFFBCE4D5),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _RingkasanRotasiItem(
                              label: 'Total Tonase Nett 2',
                              value: preview.totalTonase,
                              formatter: (v) => '${formatAngka(v)} ton',
                            ),
                          ),
                          Expanded(
                            child: _RingkasanRotasiItem(
                              label: 'Transport / kg',
                              value: preview.biayaTransportPerKg,
                              formatter: (v) => '${formatRupiah(v)}/kg',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _RingkasanRotasiItem(
                              label: 'Pendapatan Panen',
                              value: preview.totalPendapatan,
                              formatter: formatRupiah,
                            ),
                          ),
                          Expanded(
                            child: _RingkasanRotasiItem(
                              label: 'Biaya Panen + Transport',
                              value: preview.totalBiaya,
                              formatter: formatRupiah,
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
                      _RingkasanRotasiItem(
                        label: 'Profit Bersih Rotasi',
                        value: preview.profitBersih,
                        formatter: formatRupiah,
                        highlight: true,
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

class _PanenRotasiCheckbox extends StatelessWidget {
  const _PanenRotasiCheckbox({
    required this.panen,
    required this.selected,
    required this.rotasiSekarangId,
    required this.onTap,
  });

  final CatatanPanen panen;
  final bool selected;
  final int? rotasiSekarangId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    final diRotasiLain =
        panen.rotasiId != null && panen.rotasiId != rotasiSekarangId;

    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppMotion.fast,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryLight : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 1.4 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.check_box_rounded
                    : Icons.check_box_outline_blank_rounded,
                size: 20,
                color: selected ? AppColors.primary : AppColors.textTertiary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${panen.labelBlok} • ${formatTanggal(panen.tanggal)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Nett 2 ${formatAngka(panen.beratNett2Kg)} kg • '
                      '${formatRupiah(panen.pendapatan)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (diRotasiLain && panen.namaRotasi != null)
                      Text(
                        'Saat ini di: ${panen.namaRotasi}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.accent,
                          fontWeight: FontWeight.w600,
                        ),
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

class _RingkasanRotasiItem extends StatelessWidget {
  const _RingkasanRotasiItem({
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
            fontSize: highlight ? 19 : 15.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
