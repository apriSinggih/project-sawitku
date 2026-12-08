import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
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
import '../../blok_lahan/providers/blok_providers.dart';

class CatatanFormScreen extends ConsumerStatefulWidget {
  const CatatanFormScreen({super.key, this.catatan, this.blokAwal});

  final CatatanItem? catatan;
  final BlokKebun? blokAwal;

  @override
  ConsumerState<CatatanFormScreen> createState() => _CatatanFormScreenState();
}

class _CatatanFormScreenState extends ConsumerState<CatatanFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _judul = TextEditingController();
  final _isi = TextEditingController();
  int? _blokId;
  bool _disematkan = false;
  bool _menyimpan = false;

  bool get _modeEdit => widget.catatan != null;

  @override
  void initState() {
    super.initState();
    final catatan = widget.catatan;
    if (catatan != null) {
      _judul.text = catatan.judul;
      _isi.text = catatan.isi;
      _blokId = catatan.blokId;
      _disematkan = catatan.disematkan;
    } else {
      _blokId = widget.blokAwal?.id;
    }
  }

  @override
  void dispose() {
    _judul.dispose();
    _isi.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    final blok = ref.read(daftarBlokProvider).value ?? const <BlokKebun>[];
    final validBlokId = blok.any((item) => item.id == _blokId) ? _blokId : null;

    setState(() => _menyimpan = true);
    try {
      final dao = ref.read(appDatabaseProvider).catatanDao;
      final judul = _judul.text.trim();
      final isi = _isi.text.trim();
      final sekarang = DateTime.now();

      if (_modeEdit) {
        final lama = widget.catatan!;
        await dao.updateCatatan(
          CatatanBebasData(
            id: lama.id,
            judul: judul,
            isi: isi,
            blokId: validBlokId,
            disematkan: _disematkan,
            createdAt: lama.createdAt,
            updatedAt: sekarang,
          ),
        );
      } else {
        await dao.insertCatatan(
          CatatanBebasCompanion.insert(
            judul: Value(judul),
            isi: isi,
            blokId: Value(validBlokId),
            disematkan: Value(_disematkan),
            createdAt: Value(sekarang),
            updatedAt: Value(sekarang),
          ),
        );
      }

      if (!mounted) return;
      showAppSnackBar(
        context,
        _modeEdit
            ? 'Perubahan catatan disimpan'
            : 'Catatan berhasil disimpan',
      );
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      showAppSnackBar(
        context,
        'Gagal menyimpan catatan: $error',
        isError: true,
      );
    }
  }

  Future<void> _hapus() async {
    final catatan = widget.catatan;
    if (catatan == null) return;
    final yakin = await showConfirmDialog(
      context,
      title: 'Hapus catatan?',
      message: 'Catatan "${catatan.judulTampil}" akan dihapus permanen.',
    );
    if (!yakin) return;
    await ref.read(appDatabaseProvider).catatanDao.deleteCatatan(catatan.id);
    if (!mounted) return;
    showAppSnackBar(context, 'Catatan dihapus');
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final blok = ref.watch(daftarBlokProvider).value ?? const <BlokKebun>[];
    final blokTerpilih = blok.any((item) => item.id == _blokId) ? _blokId : null;

    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          title: _modeEdit ? 'Edit Catatan' : 'Tulis Catatan',
          subtitle: 'Catat kejadian lapangan, pengingat, atau ide cepat',
          actions: [
            IconButton(
              tooltip: 'Sematkan catatan',
              onPressed: () => setState(() => _disematkan = !_disematkan),
              icon: Icon(
                _disematkan
                    ? Icons.push_pin_rounded
                    : Icons.push_pin_outlined,
                color: _disematkan ? AppColors.accent : AppColors.textSecondary,
                size: 20,
              ),
            ),
            if (_modeEdit)
              IconButton(
                tooltip: 'Hapus catatan',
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
                  : (_modeEdit ? 'Simpan Perubahan' : 'Simpan Catatan'),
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
                        TextFormField(
                          controller: _judul,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: fieldDecoration(
                            label: 'Judul (opsional)',
                            hint: 'Contoh: Kondisi parit blok B',
                            icon: Icons.title_rounded,
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _isi,
                          autofocus: !_modeEdit,
                          minLines: 7,
                          maxLines: null,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: fieldDecoration(
                            label: 'Isi catatan',
                            hint:
                                'Tulis apa saja yang perlu dicatat cepat...',
                          ),
                          validator: (value) {
                            if ((value == null || value.trim().isEmpty) &&
                                _judul.text.trim().isEmpty) {
                              return 'Tulis isi atau judul catatan';
                            }
                            return null;
                          },
                        ),
                        if (blok.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          GlassSelectFormField<int?>(
                            value: blokTerpilih,
                            label: 'Blok terkait (opsional)',
                            hint: 'Tanpa blok',
                            icon: Icons.forest_rounded,
                            sheetTitle: 'Pilih Blok Terkait',
                            sheetSubtitle:
                                'Tandai catatan untuk blok tertentu atau biarkan umum',
                            options: [
                              const GlassSelectOption<int?>(
                                value: null,
                                label: 'Tanpa blok',
                                subtitle: 'Catatan umum kebun',
                                icon: Icons.notes_rounded,
                              ),
                              for (final item in blok)
                                GlassSelectOption<int?>(
                                  value: item.id,
                                  label: item.namaBlok,
                                  subtitle:
                                      '${formatAngka(item.luasHektar)} ha • '
                                      '${formatAngka(item.jumlahPokok)} pokok',
                                  icon: Icons.forest_rounded,
                                ),
                            ],
                            onChanged: (value) =>
                                setState(() => _blokId = value),
                          ),
                        ],
                      ],
                    ),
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
