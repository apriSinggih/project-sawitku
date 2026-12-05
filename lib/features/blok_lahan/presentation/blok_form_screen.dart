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

class BlokFormScreen extends ConsumerStatefulWidget {
  const BlokFormScreen({super.key, this.blok});

  final BlokKebun? blok;

  @override
  ConsumerState<BlokFormScreen> createState() => _BlokFormScreenState();
}

class _BlokFormScreenState extends ConsumerState<BlokFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nama;
  late final TextEditingController _luas;
  late final TextEditingController _pokok;
  late final TextEditingController _tahun;
  bool _menyimpan = false;

  bool get _modeEdit => widget.blok != null;

  @override
  void initState() {
    super.initState();
    final blok = widget.blok;
    _nama = TextEditingController(text: blok?.namaBlok ?? '');
    _luas = TextEditingController(
      text: blok == null ? '' : formatAngkaInput(blok.luasHektar),
    );
    _pokok = TextEditingController(
      text: blok == null ? '' : '${blok.jumlahPokok}',
    );
    _tahun = TextEditingController(
      text: '${blok?.tahunTanam ?? DateTime.now().year}',
    );
  }

  @override
  void dispose() {
    _nama.dispose();
    _luas.dispose();
    _pokok.dispose();
    _tahun.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _menyimpan = true);
    final nama = _nama.text.trim();
    final luas = parseAngka(_luas.text) ?? 0;
    final pokok = parseBulat(_pokok.text) ?? 0;
    final tahun = parseBulat(_tahun.text) ?? DateTime.now().year;
    final dao = ref.read(appDatabaseProvider).blokLahanDao;

    try {
      if (_modeEdit) {
        final lama = widget.blok!;
        await dao.updateBlok(
          BlokLahanData(
            id: lama.id,
            namaBlok: nama,
            luasHektar: luas,
            jumlahPokok: pokok,
            tahunTanam: tahun,
            createdAt: lama.createdAt,
          ),
        );
      } else {
        await dao.insertBlok(
          BlokLahanCompanion.insert(
            namaBlok: nama,
            luasHektar: luas,
            jumlahPokok: pokok,
            tahunTanam: tahun,
          ),
        );
      }
      if (!mounted) return;
      showAppSnackBar(
        context,
        _modeEdit
            ? 'Perubahan blok disimpan'
            : 'Blok baru berhasil ditambahkan',
      );
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      showAppSnackBar(context, 'Gagal menyimpan blok: $error', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final luas = parseAngka(_luas.text) ?? 0;
    final pokok = parseBulat(_pokok.text) ?? 0;
    final kerapatan = luas > 0 ? pokok / luas : 0.0;
    final reduceMotion = AppMotion.reduceMotion(context);

    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          title: _modeEdit ? 'Edit Blok' : 'Tambah Blok',
          subtitle: 'Profil areal & jumlah pokok sawit',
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
            label: Text(_menyimpan ? 'Menyimpan...' : 'Simpan Blok'),
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              const SectionHeader(
                title: 'Informasi Blok',
                subtitle: 'Data dasar area kebun yang dikelola',
              ),
              FadeSlideIn(
                child: GlassSurface(
                  tone: GlassTone.strong,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nama,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: fieldDecoration(
                          label: 'Nama blok',
                          hint: 'Contoh: Blok A1 - Sungai',
                          icon: Icons.forest_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Nama blok wajib diisi';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _luas,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              textInputAction: TextInputAction.next,
                              onChanged: (_) => setState(() {}),
                              decoration: fieldDecoration(
                                label: 'Luas',
                                hint: '2,5',
                                suffix: 'ha',
                              ),
                              validator: (value) {
                                final angka = parseAngka(value ?? '');
                                if (angka == null || angka <= 0) {
                                  return 'Isi luas > 0';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _pokok,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              textInputAction: TextInputAction.next,
                              onChanged: (_) => setState(() {}),
                              decoration: fieldDecoration(
                                label: 'Jumlah pokok',
                                hint: '250',
                                suffix: 'pohon',
                              ),
                              validator: (value) {
                                final angka = parseBulat(value ?? '');
                                if (angka == null || angka <= 0) {
                                  return 'Isi jumlah > 0';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _tahun,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: fieldDecoration(
                          label: 'Tahun tanam',
                          hint: '2020',
                          icon: Icons.calendar_today_rounded,
                        ),
                        validator: (value) {
                          final tahun = parseBulat(value ?? '');
                          final sekarang = DateTime.now().year;
                          if (tahun == null ||
                              tahun < 1950 ||
                              tahun > sekarang) {
                            return 'Isi tahun 1950 - $sekarang';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FadeSlideIn(
                delay: AppMotion.staggerStep,
                child: GlassSurface(
                  tone: GlassTone.tinted,
                  blur: true,
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.glassSurfaceStrong,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: const Icon(
                          Icons.info_outline_rounded,
                          color: AppColors.primary,
                          size: 19,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Estimasi kerapatan',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            AnimatedSwitcher(
                              duration: reduceMotion
                                  ? Duration.zero
                                  : AppMotion.fast,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                key: ValueKey(kerapatan.toStringAsFixed(1)),
                                child: Text(
                                  kerapatan > 0
                                      ? '${formatAngka(kerapatan)} pokok/ha'
                                      : 'Isi luas dan jumlah pokok',
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    color: AppColors.primaryDark,
                                    fontWeight: FontWeight.w800,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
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
            ],
          ),
        ),
      ),
    );
  }
}
