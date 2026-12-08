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

class TabunganFormScreen extends ConsumerStatefulWidget {
  const TabunganFormScreen({super.key, this.item});

  final TabunganItem? item;

  @override
  ConsumerState<TabunganFormScreen> createState() => _TabunganFormScreenState();
}

class _TabunganFormScreenState extends ConsumerState<TabunganFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nominal = TextEditingController();
  final _keterangan = TextEditingController();
  final _catatan = TextEditingController();
  late final TextEditingController _tanggalTeks;
  late DateTime _tanggal;
  JenisTabungan _jenis = JenisTabungan.setor;
  bool _menyimpan = false;

  bool get _modeEdit => widget.item != null;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    if (item != null) {
      _jenis = item.jenis;
      _nominal.text = formatAngkaInput(item.nominal);
      _tanggal = dateOnly(item.tanggal);
      _keterangan.text = item.keterangan;
      _catatan.text = item.catatan ?? '';
    } else {
      _tanggal = dateOnly(DateTime.now());
    }
    _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
  }

  @override
  void dispose() {
    _nominal.dispose();
    _keterangan.dispose();
    _catatan.dispose();
    _tanggalTeks.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      helpText: 'Pilih tanggal tabungan',
    );
    if (picked == null) return;
    setState(() {
      _tanggal = dateOnly(picked);
      _tanggalTeks.text = formatTanggal(_tanggal);
    });
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    final nominal =
        parseAngka(_nominal.text, anggapTitikRibuan: true) ?? 0;

    setState(() => _menyimpan = true);
    try {
      final dao = ref.read(appDatabaseProvider).catatanDao;
      final keterangan = _keterangan.text.trim();
      final catatanRaw = _catatan.text.trim();
      final catatan = catatanRaw.isEmpty ? null : catatanRaw;

      if (_modeEdit) {
        final lama = widget.item!;
        await dao.updateTabungan(
          CatatanTabunganData(
            id: lama.id,
            jenis: _jenis.kode,
            nominal: nominal,
            tanggal: _tanggal,
            keterangan: keterangan,
            catatan: catatan,
            createdAt: lama.createdAt,
          ),
        );
      } else {
        await dao.insertTabungan(
          CatatanTabunganCompanion.insert(
            jenis: _jenis.kode,
            nominal: nominal,
            tanggal: _tanggal,
            keterangan: Value(keterangan),
            catatan: Value(catatan),
          ),
        );
      }

      if (!mounted) return;
      showAppSnackBar(
        context,
        _modeEdit
            ? 'Perubahan catatan tabungan disimpan'
            : 'Catatan tabungan berhasil disimpan',
      );
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      showAppSnackBar(
        context,
        'Gagal menyimpan tabungan: $error',
        isError: true,
      );
    }
  }

  Future<void> _hapus() async {
    final item = widget.item;
    if (item == null) return;
    final yakin = await showConfirmDialog(
      context,
      title: 'Hapus catatan tabungan?',
      message:
          'Catatan "${item.labelTampil}" (${formatRupiah(item.nominal)}) '
          'akan dihapus permanen.',
    );
    if (!yakin) return;
    await ref.read(appDatabaseProvider).catatanDao.deleteTabungan(item.id);
    if (!mounted) return;
    showAppSnackBar(context, 'Catatan tabungan dihapus');
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          title: _modeEdit ? 'Edit Catatan Tabungan' : 'Catat Tabungan',
          subtitle: 'Catatan mandiri • tidak memengaruhi penghasilan',
          actions: [
            if (_modeEdit)
              IconButton(
                tooltip: 'Hapus tabungan',
                onPressed: _hapus,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.danger,
                  size: 20,
                ),
              ),
            const SizedBox(width: 4),
          ],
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
                  : (_modeEdit ? 'Simpan Perubahan' : 'Simpan Tabungan'),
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
                FadeSlideIn(
                  child: GlassSurface(
                    tone: GlassTone.strong,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _JenisTabunganPill(
                                label: 'Setor (+)',
                                icon: Icons.south_west_rounded,
                                selected: _jenis == JenisTabungan.setor,
                                activeColor: AppColors.primaryDark,
                                onTap: () => setState(
                                  () => _jenis = JenisTabungan.setor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _JenisTabunganPill(
                                label: 'Tarik (-)',
                                icon: Icons.north_east_rounded,
                                selected: _jenis == JenisTabungan.tarik,
                                activeColor: AppColors.accent,
                                onTap: () => setState(
                                  () => _jenis = JenisTabungan.tarik,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _nominal,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.,]'),
                            ),
                          ],
                          decoration: fieldDecoration(
                            label: 'Nominal',
                            hint: '0',
                            suffix: 'Rp',
                            icon: Icons.savings_rounded,
                          ),
                          validator: (value) {
                            final angka = parseAngka(
                              value ?? '',
                              anggapTitikRibuan: true,
                            );
                            if (angka == null || angka <= 0) {
                              return 'Isi nominal > 0';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _tanggalTeks,
                          readOnly: true,
                          onTap: _pilihTanggal,
                          decoration: fieldDecoration(
                            label: 'Tanggal',
                            icon: Icons.calendar_today_rounded,
                            suffixIcon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _keterangan,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: fieldDecoration(
                            label: 'Keterangan (opsional)',
                            hint: 'Contoh: Sisihan panen / Dana cadangan',
                            icon: Icons.label_outline_rounded,
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _catatan,
                          maxLines: 3,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: fieldDecoration(
                            label: 'Catatan tambahan (opsional)',
                            hint: 'Contoh: Rekening BRI / kas rumah',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                GlassSurface(
                  tone: GlassTone.tinted,
                  showShadow: false,
                  padding: const EdgeInsets.all(14),
                  borderRadius: AppRadius.md,
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Catatan tabungan bersifat terpisah dan tidak mengubah '
                          'data penghasilan atau profit kebun.',
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.45,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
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

class _JenisTabunganPill extends StatelessWidget {
  const _JenisTabunganPill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.activeColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color activeColor;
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
            color: selected ? activeColor : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: selected ? activeColor : AppColors.border,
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
              Text(
                label,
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
