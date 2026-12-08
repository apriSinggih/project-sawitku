import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/kategori.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_dropdown.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../../blok_lahan/presentation/blok_form_screen.dart';
import '../../blok_lahan/providers/blok_providers.dart';

class JadwalFormScreen extends ConsumerStatefulWidget {
  const JadwalFormScreen({super.key, this.jadwal, this.blokAwal});

  final JadwalPerawatan? jadwal;
  final BlokKebun? blokAwal;

  @override
  ConsumerState<JadwalFormScreen> createState() => _JadwalFormScreenState();
}

class _JadwalFormScreenState extends ConsumerState<JadwalFormScreen> {
  static const _kategoriJadwal = <KategoriPerawatan>[
    KategoriPerawatan.pemupukan,
    KategoriPerawatan.semprotGulma,
    KategoriPerawatan.pruning,
  ];
  static const _presetInterval = <int>[60, 90, 120, 180];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _interval;
  late final TextEditingController _tanggalTeks;
  late DateTime _tanggalTerakhir;
  late KategoriPerawatan _kategori;
  int? _blokId;
  bool _menyimpan = false;

  bool get _modeEdit => widget.jadwal != null;

  @override
  void initState() {
    super.initState();
    final jadwal = widget.jadwal;
    final parsedKategori = jadwal == null
        ? KategoriPerawatan.pemupukan
        : KategoriPerawatan.fromKode(jadwal.kategori);
    _kategori = _kategoriJadwal.contains(parsedKategori)
        ? parsedKategori
        : KategoriPerawatan.pemupukan;
    _blokId = jadwal?.blokId ?? widget.blokAwal?.id;
    _tanggalTerakhir = dateOnly(jadwal?.tanggalTerakhir ?? DateTime.now());
    _tanggalTeks = TextEditingController(
      text: formatTanggal(_tanggalTerakhir),
    );
    _interval = TextEditingController(
      text: '${jadwal?.intervalHari ?? _kategori.intervalDefault}',
    );
  }

  @override
  void dispose() {
    _interval.dispose();
    _tanggalTeks.dispose();
    super.dispose();
  }

  void _pilihKategori(KategoriPerawatan kategori) {
    setState(() {
      _kategori = kategori;
      if (!_modeEdit && kategori.intervalDefault > 0) {
        _interval.text = '${kategori.intervalDefault}';
      }
    });
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalTerakhir,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      helpText: 'Pilih tanggal terakhir',
    );
    if (picked == null) return;
    setState(() {
      _tanggalTerakhir = dateOnly(picked);
      _tanggalTeks.text = formatTanggal(_tanggalTerakhir);
    });
  }

  Future<void> _simpan(List<BlokKebun> blok) async {
    if (!_formKey.currentState!.validate()) return;
    final blokId = _blokId;
    if (blokId == null || !blok.any((item) => item.id == blokId)) {
      showAppSnackBar(
        context,
        'Pilih blok lahan terlebih dahulu',
        isError: true,
      );
      return;
    }

    final interval = parseBulat(_interval.text) ?? 0;
    setState(() => _menyimpan = true);
    try {
      await ref
          .read(appDatabaseProvider)
          .perawatanDao
          .simpanAtauPerbaruiJadwal(
            id: widget.jadwal?.id,
            blokId: blokId,
            kategori: _kategori.kode,
            intervalHari: interval,
            tanggalTerakhir: _tanggalTerakhir,
          );
      if (!mounted) return;
      showAppSnackBar(
        context,
        _modeEdit
            ? 'Jadwal perawatan diperbarui'
            : 'Jadwal perawatan ditambahkan',
      );
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      showAppSnackBar(context, 'Gagal menyimpan jadwal: $error', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final blok = ref.watch(daftarBlokProvider).value ?? const <BlokKebun>[];
    final blokIdTerpilih = blok.any((item) => item.id == _blokId)
        ? _blokId
        : null;
    final interval = parseBulat(_interval.text) ?? 0;
    final tanggalBerikutnya = interval > 0
        ? _tanggalTerakhir.add(Duration(days: interval))
        : null;
    final sisaHari = tanggalBerikutnya == null
        ? null
        : selisihHari(tanggalBerikutnya);

    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          title: _modeEdit ? 'Edit Jadwal' : 'Tambah Jadwal',
          subtitle: 'Atur rotasi perawatan berkala per blok',
        ),
        bottomNavigationBar: GlassBottomBarContainer(
          child: FilledButton.icon(
            onPressed: _menyimpan ? null : () => _simpan(blok),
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
                  : (_modeEdit ? 'Simpan Perubahan' : 'Simpan Jadwal'),
            ),
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              const SectionHeader(
                title: 'Detail Jadwal',
                subtitle: 'Blok lahan, kategori perawatan, dan tanggal terakhir',
              ),
              FadeSlideIn(
                child: GlassSurface(
                  tone: GlassTone.strong,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                          sheetSubtitle: 'Jadwal rotasi untuk area kebun ini',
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
                      const SizedBox(height: 16),
                      const Text(
                        'Jenis perawatan',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final kategori in _kategoriJadwal)
                            _KategoriJadwalPill(
                              kategori: kategori,
                              selected: _kategori == kategori,
                              onTap: () => _pilihKategori(kategori),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _tanggalTeks,
                        readOnly: true,
                        onTap: _pilihTanggal,
                        decoration: fieldDecoration(
                          label: 'Tanggal terakhir dikerjakan',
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
                title: 'Interval Rotasi',
                subtitle: 'Jarak hari menuju perawatan berikutnya',
              ),
              FadeSlideIn(
                delay: AppMotion.staggerStep,
                child: GlassSurface(
                  tone: GlassTone.strong,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: _interval,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: (_) => setState(() {}),
                        decoration: fieldDecoration(
                          label: 'Interval rotasi',
                          hint: '120',
                          suffix: 'hari',
                          icon: Icons.repeat_rounded,
                        ),
                        validator: (value) {
                          final hari = parseBulat(value ?? '');
                          if (hari == null || hari <= 0) {
                            return 'Isi interval lebih dari 0 hari';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Pilih cepat interval',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final hari in _presetInterval)
                            _IntervalPresetPill(
                              hari: hari,
                              selected: interval == hari,
                              onTap: () {
                                setState(() {
                                  _interval.text = '$hari';
                                });
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              FadeSlideIn(
                delay: AppMotion.staggerStep * 2,
                child: GlassSurface(
                  tone: GlassTone.dark,
                  blur: true,
                  borderRadius: AppRadius.xl,
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                          ),
                        ),
                        child: const Icon(
                          Icons.event_repeat_rounded,
                          color: Color(0xFFBCE4D5),
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'JADWAL BERIKUTNYA',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.85,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              tanggalBerikutnya == null
                                  ? 'Isi interval > 0 hari'
                                  : formatTanggal(tanggalBerikutnya),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ),
                            if (sisaHari != null) ...[
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: sisaHari < 0
                                      ? AppColors.danger.withValues(alpha: 0.35)
                                      : sisaHari <= 7
                                      ? AppColors.accent.withValues(alpha: 0.35)
                                      : Colors.white.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.pill,
                                  ),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.2),
                                  ),
                                ),
                                child: Text(
                                  formatSelisihHari(sisaHari),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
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

class _KategoriJadwalPill extends StatelessWidget {
  const _KategoriJadwalPill({
    required this.kategori,
    required this.selected,
    required this.onTap,
  });

  final KategoriPerawatan kategori;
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
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDark : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected ? AppColors.primaryDark : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                kategori.icon,
                size: 15,
                color: selected ? Colors.white : AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                kategori.label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntervalPresetPill extends StatelessWidget {
  const _IntervalPresetPill({
    required this.hari,
    required this.selected,
    required this.onTap,
  });

  final int hari;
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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryLight : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : AppColors.border,
            ),
          ),
          child: Text(
            '$hari hari',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.primaryDark : AppColors.textSecondary,
            ),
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
            'Tambahkan blok terlebih dahulu agar jadwal rotasi bisa dikaitkan '
            'dengan blok kebun.',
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
