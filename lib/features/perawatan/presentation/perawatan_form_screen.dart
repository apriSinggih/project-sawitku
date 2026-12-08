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
import '../../../core/utils/kategori.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_dropdown.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../../blok_lahan/presentation/blok_form_screen.dart';
import '../../blok_lahan/providers/blok_providers.dart';

class PerawatanFormScreen extends ConsumerStatefulWidget {
  const PerawatanFormScreen({
    super.key,
    this.blokAwal,
    this.aktivitas,
    this.materialAwal,
    this.kategoriAwal,
  });

  final BlokKebun? blokAwal;
  final Aktivitas? aktivitas;
  final List<MaterialBahan>? materialAwal;
  final KategoriPerawatan? kategoriAwal;

  @override
  ConsumerState<PerawatanFormScreen> createState() =>
      _PerawatanFormScreenState();
}

class _PerawatanFormScreenState extends ConsumerState<PerawatanFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _catatan = TextEditingController();
  final _tenagaKerja = TextEditingController();
  final _interval = TextEditingController(text: '120');
  late final TextEditingController _tanggalTeks;
  late DateTime _tanggal;
  final List<_MaterialDraft> _materials = [];

  int? _blokId;
  KategoriPerawatan _kategori = KategoriPerawatan.pemupukan;
  bool _perbaruiJadwal = true;
  bool _memuatMaterial = false;
  bool _menyimpan = false;

  bool get _modeEdit => widget.aktivitas != null;

  @override
  void initState() {
    super.initState();
    final aktivitas = widget.aktivitas;
    if (aktivitas != null) {
      _blokId = aktivitas.blokId;
      _kategori = KategoriPerawatan.fromKode(aktivitas.kategori);
      _tanggal = dateOnly(aktivitas.tanggal);
      _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
      if (aktivitas.biayaTenagaKerja > 0) {
        _tenagaKerja.text = formatAngkaInput(aktivitas.biayaTenagaKerja);
      }
      _catatan.text = aktivitas.catatan ?? '';
      _perbaruiJadwal = false;
      _interval.text =
          '${_kategori.intervalDefault > 0 ? _kategori.intervalDefault : 120}';
      if (widget.materialAwal != null) {
        _isiDraftMaterial(widget.materialAwal!);
      } else {
        _memuatMaterial = true;
        _muatMaterialDariDb(aktivitas.id);
      }
    } else {
      _tanggal = dateOnly(DateTime.now());
      _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
      _blokId = widget.blokAwal?.id;
      if (widget.kategoriAwal != null) {
        _kategori = widget.kategoriAwal!;
        _perbaruiJadwal = _kategori != KategoriPerawatan.lainnya;
        if (_kategori.intervalDefault > 0) {
          _interval.text = '${_kategori.intervalDefault}';
        }
      }
      _materials.add(_MaterialDraft());
    }
  }

  void _isiDraftMaterial(List<MaterialBahan> items) {
    for (final item in items) {
      final draft = _MaterialDraft()
        ..nama.text = item.namaBahan
        ..dosis.text = item.dosisPerPokok == null
            ? ''
            : formatAngkaInput(item.dosisPerPokok!)
        ..jumlah.text = formatAngkaInput(item.jumlahTotal)
        ..harga.text = item.hargaSatuan > 0
            ? formatAngkaInput(item.hargaSatuan)
            : ''
        ..satuan = item.satuan;
      _materials.add(draft);
    }
  }

  Future<void> _muatMaterialDariDb(int aktivitasId) async {
    final rows = await ref
        .read(appDatabaseProvider)
        .perawatanDao
        .getMaterialUntukAktivitas(aktivitasId);
    if (!mounted) return;
    setState(() {
      _isiDraftMaterial(rows.map(MaterialBahan.fromRow).toList());
      _memuatMaterial = false;
    });
  }

  @override
  void dispose() {
    _catatan.dispose();
    _tenagaKerja.dispose();
    _interval.dispose();
    _tanggalTeks.dispose();
    for (final material in _materials) {
      material.dispose();
    }
    super.dispose();
  }

  BlokKebun? _cariBlok(List<BlokKebun> blok) {
    for (final item in blok) {
      if (item.id == _blokId) return item;
    }
    return null;
  }

  void _pilihKategori(KategoriPerawatan kategori) {
    setState(() {
      _kategori = kategori;
      _perbaruiJadwal = kategori != KategoriPerawatan.lainnya;
      if (kategori.intervalDefault > 0) {
        _interval.text = '${kategori.intervalDefault}';
      }
      if (kategori != KategoriPerawatan.pemupukan) {
        for (final material in _materials) {
          material.dosis.clear();
        }
      }
    });
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      helpText: 'Pilih tanggal aktivitas',
    );
    if (picked == null) return;
    setState(() {
      _tanggal = dateOnly(picked);
      _tanggalTeks.text = formatTanggal(_tanggal);
    });
  }

  void _hitungTotal(_MaterialDraft material) {
    if (_kategori != KategoriPerawatan.pemupukan) return;
    final blok = _cariBlok(ref.read(daftarBlokProvider).value ?? []);
    if (blok == null) return;
    final dosis = parseAngka(material.dosis.text);
    if (dosis == null) return;
    material.jumlah.text = _formatInput(dosis * blok.jumlahPokok);
  }

  void _hitungSemuaTotal(List<BlokKebun> blok) {
    if (_kategori != KategoriPerawatan.pemupukan) return;
    final terpilih = _cariBlok(blok);
    if (terpilih == null) return;
    for (final material in _materials) {
      final dosis = parseAngka(material.dosis.text);
      if (dosis != null) {
        material.jumlah.text = _formatInput(dosis * terpilih.jumlahPokok);
      }
    }
  }

  String _formatInput(double value) {
    if (value == value.roundToDouble()) return value.toStringAsFixed(0);
    return value
        .toStringAsFixed(2)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  void _tambahMaterial({String nama = '', String satuan = 'Kg'}) {
    setState(() {
      final kosong = _materials.indexWhere(
        (material) => !_materialTerisi(material),
      );
      if (kosong >= 0) {
        _materials[kosong]
          ..nama.text = nama
          ..satuan = satuan;
        return;
      }
      final material = _MaterialDraft()
        ..nama.text = nama
        ..satuan = satuan;
      _materials.add(material);
    });
  }

  void _hapusMaterial(int index) {
    setState(() {
      _materials.removeAt(index).dispose();
    });
  }

  double get _totalMaterial {
    var total = 0.0;
    for (final material in _materials.where(_materialTerisi)) {
      final jumlah =
          parseAngka(material.jumlah.text, anggapTitikRibuan: true) ?? 0;
      final harga =
          parseAngka(material.harga.text, anggapTitikRibuan: true) ?? 0;
      total += jumlah * harga;
    }
    return total;
  }

  double get _totalBiaya {
    return _totalMaterial +
        (parseAngka(_tenagaKerja.text, anggapTitikRibuan: true) ?? 0);
  }

  bool _materialTerisi(_MaterialDraft material) {
    return material.nama.text.trim().isNotEmpty ||
        material.dosis.text.trim().isNotEmpty ||
        material.jumlah.text.trim().isNotEmpty ||
        material.harga.text.trim().isNotEmpty;
  }

  Future<void> _simpan(List<BlokKebun> blok) async {
    if (!_formKey.currentState!.validate()) return;
    final blokId = _blokId;
    if (blokId == null || _cariBlok(blok) == null) {
      showAppSnackBar(
        context,
        'Pilih blok lahan terlebih dahulu',
        isError: true,
      );
      return;
    }

    setState(() => _menyimpan = true);
    final materialTerisi = _materials.where(_materialTerisi).toList();
    final interval = parseBulat(_interval.text) ?? 0;

    try {
      final dao = ref.read(appDatabaseProvider).perawatanDao;
      final biayaTenaga =
          parseAngka(_tenagaKerja.text, anggapTitikRibuan: true) ?? 0;
      final catatanTeks = _catatan.text.trim().isEmpty
          ? null
          : _catatan.text.trim();
      final materialCompanions = [
        for (final material in materialTerisi)
          DetailMaterialCompanion.insert(
            aktivitasId: 0,
            namaBahan: material.nama.text.trim(),
            dosisPerPokok: Value(
              _kategori == KategoriPerawatan.pemupukan
                  ? parseAngka(material.dosis.text)
                  : null,
            ),
            jumlahTotal:
                parseAngka(material.jumlah.text, anggapTitikRibuan: true) ?? 0,
            satuan: material.satuan,
            hargaSatuan:
                parseAngka(material.harga.text, anggapTitikRibuan: true) ?? 0,
          ),
      ];
      final jadwalCompanion =
          _perbaruiJadwal &&
              _kategori != KategoriPerawatan.lainnya &&
              interval > 0
          ? JadwalRotasiCompanion.insert(
              blokId: blokId,
              kategori: _kategori.kode,
              intervalHari: interval,
              tanggalTerakhir: _tanggal,
              tanggalBerikutnya: _tanggal.add(Duration(days: interval)),
            )
          : null;

      if (_modeEdit) {
        await dao.perbaruiAktivitas(
          aktivitas: AktivitasPerawatanData(
            id: widget.aktivitas!.id,
            blokId: blokId,
            kategori: _kategori.kode,
            tanggal: _tanggal,
            biayaTenagaKerja: biayaTenaga,
            totalBiayaMaterial: _totalMaterial,
            catatan: catatanTeks,
          ),
          materials: materialCompanions,
          jadwal: jadwalCompanion,
        );
      } else {
        await dao.simpanAktivitas(
          aktivitas: AktivitasPerawatanCompanion.insert(
            blokId: blokId,
            kategori: _kategori.kode,
            tanggal: _tanggal,
            biayaTenagaKerja: biayaTenaga,
            totalBiayaMaterial: _totalMaterial,
            catatan: Value(catatanTeks),
          ),
          materials: materialCompanions,
          jadwal: jadwalCompanion,
        );
      }

      if (!mounted) return;
      showAppSnackBar(
        context,
        _modeEdit
            ? 'Perubahan perawatan berhasil disimpan'
            : 'Aktivitas perawatan berhasil disimpan',
      );
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      showAppSnackBar(
        context,
        'Gagal menyimpan perawatan: $error',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final blokAsync = ref.watch(daftarBlokProvider);
    final blok = blokAsync.value ?? const <BlokKebun>[];
    final interval = parseBulat(_interval.text) ?? 0;
    final blokIdTerpilih = blok.any((item) => item.id == _blokId)
        ? _blokId
        : null;
    final reduceMotion = AppMotion.reduceMotion(context);
    final animDuration = reduceMotion ? Duration.zero : AppMotion.medium;

    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          title: _modeEdit ? 'Edit Perawatan' : 'Catat Perawatan',
          subtitle: 'Input bahan, upah, dan jadwal rotasi',
        ),
        bottomNavigationBar: GlassBottomBarContainer(
          child: FilledButton.icon(
            onPressed: (_menyimpan || _memuatMaterial)
                ? null
                : () => _simpan(blok),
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
                  : (_modeEdit ? 'Simpan Perubahan' : 'Simpan Perawatan'),
            ),
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              const SectionHeader(
                title: 'Detail Aktivitas',
                subtitle: 'Blok, jenis pekerjaan, dan tanggal',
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
                          sheetSubtitle: 'Perawatan & kalkulator dosis pupuk',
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
                            setState(() => _blokId = value);
                            _hitungSemuaTotal(blok);
                          },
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
                          for (final kategori in KategoriPerawatan.values)
                            _KategoriPill(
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
                          label: 'Tanggal aktivitas',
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
              SectionHeader(
                title: 'Material & Bahan',
                subtitle: _kategori == KategoriPerawatan.pemupukan
                    ? 'Dosis otomatis dikali jumlah pokok blok'
                    : 'Opsional, tambahkan bahan yang digunakan',
              ),
              GlassSurface(
                tone: GlassTone.strong,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pilih cepat',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final preset in daftarPresetBahan)
                          ActionChip(
                            label: Text(
                              preset.nama,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            onPressed: () => _tambahMaterial(
                              nama: preset.nama,
                              satuan: preset.satuan,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (_memuatMaterial)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (_materials.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          'Belum ada material. Aktivitas tanpa material tetap '
                          'bisa disimpan.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ),
                    for (var i = 0; i < _materials.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _MaterialEditor(
                          key: ObjectKey(_materials[i]),
                          draft: _materials[i],
                          kategori: _kategori,
                          onDosisChanged: () {
                            setState(() => _hitungTotal(_materials[i]));
                          },
                          onChanged: () => setState(() {}),
                          onHapus: () => _hapusMaterial(i),
                          validatorNama: (value) {
                            if (!_materialTerisi(_materials[i])) return null;
                            if (value == null || value.trim().isEmpty) {
                              return 'Nama bahan wajib diisi';
                            }
                            return null;
                          },
                          validatorJumlah: (value) {
                            if (!_materialTerisi(_materials[i])) return null;
                            final jumlah = parseAngka(
                              value ?? '',
                              anggapTitikRibuan: true,
                            );
                            if (jumlah == null || jumlah <= 0) {
                              return 'Jumlah harus > 0';
                            }
                            return null;
                          },
                        ),
                      ),
                    OutlinedButton.icon(
                      onPressed: () => _tambahMaterial(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                      ),
                      icon: const Icon(Icons.add_rounded, size: 17),
                      label: const Text('Tambah Material'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const SectionHeader(
                title: 'Biaya',
                subtitle: 'Upah pekerja dan total pengeluaran',
              ),
              GlassSurface(
                tone: GlassTone.strong,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _tenagaKerja,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      onChanged: (_) => setState(() {}),
                      decoration: fieldDecoration(
                        label: 'Biaya tenaga kerja',
                        hint: '0',
                        suffix: 'Rp',
                        icon: Icons.groups_rounded,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GlassSurface(
                      tone: GlassTone.tinted,
                      showShadow: false,
                      padding: const EdgeInsets.all(14),
                      borderRadius: AppRadius.md,
                      child: Column(
                        children: [
                          InfoRow(
                            label: 'Total material',
                            value: formatRupiah(_totalMaterial),
                          ),
                          InfoRow(
                            label: 'Tenaga kerja',
                            value: formatRupiah(
                              parseAngka(
                                    _tenagaKerja.text,
                                    anggapTitikRibuan: true,
                                  ) ??
                                  0,
                            ),
                          ),
                          const Divider(),
                          InfoRow(
                            label: 'Total biaya',
                            value: formatRupiah(_totalBiaya),
                            valueColor: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedSize(
                duration: animDuration,
                curve: AppMotion.easeOut,
                child: _kategori == KategoriPerawatan.lainnya
                    ? const SizedBox.shrink()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 22),
                          const SectionHeader(
                            title: 'Jadwal Rotasi',
                            subtitle:
                                'Pengingat otomatis untuk perawatan berikutnya',
                          ),
                          GlassSurface(
                            tone: GlassTone.strong,
                            child: Column(
                              children: [
                                SwitchListTile(
                                  contentPadding: EdgeInsets.zero,
                                  value: _perbaruiJadwal,
                                  activeThumbColor: AppColors.primary,
                                  title: const Text(
                                    'Perbarui jadwal berikutnya',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  subtitle: Text(
                                    'Jadwal ${_kategori.label.toLowerCase()} blok ini '
                                    'akan diperbarui otomatis.',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  onChanged: (value) =>
                                      setState(() => _perbaruiJadwal = value),
                                ),
                                AnimatedSize(
                                  duration: animDuration,
                                  curve: AppMotion.easeOut,
                                  child: _perbaruiJadwal
                                      ? Column(
                                          children: [
                                            const SizedBox(height: 8),
                                            TextFormField(
                                              controller: _interval,
                                              keyboardType:
                                                  TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .digitsOnly,
                                              ],
                                              onChanged: (_) => setState(() {}),
                                              decoration: fieldDecoration(
                                                label: 'Interval rotasi',
                                                suffix: 'hari',
                                                icon: Icons.repeat_rounded,
                                              ),
                                              validator: (value) {
                                                if (!_perbaruiJadwal) {
                                                  return null;
                                                }
                                                final hari = parseBulat(
                                                  value ?? '',
                                                );
                                                if (hari == null || hari <= 0) {
                                                  return 'Isi interval lebih dari 0 hari';
                                                }
                                                return null;
                                              },
                                            ),
                                            const SizedBox(height: 12),
                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.event_repeat_rounded,
                                                  size: 17,
                                                  color: AppColors.primary,
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    interval > 0
                                                        ? 'Perawatan berikutnya: '
                                                              '${formatTanggal(_tanggal.add(Duration(days: interval)))}'
                                                        : 'Isi interval untuk melihat tanggal berikutnya',
                                                    style: const TextStyle(
                                                      fontSize: 12.5,
                                                      color:
                                                          AppColors.primaryDark,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 22),
              const SectionHeader(title: 'Catatan'),
              GlassSurface(
                tone: GlassTone.strong,
                child: TextFormField(
                  controller: _catatan,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: fieldDecoration(
                    label: 'Catatan (opsional)',
                    hint: 'Contoh: pupuk dibagi 2 aplikasi',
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

class _KategoriPill extends StatelessWidget {
  const _KategoriPill({
    required this.kategori,
    required this.selected,
    required this.onTap,
  });

  final KategoriPerawatan kategori;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.fast,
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
            'Tambahkan blok terlebih dahulu agar perawatan bisa dikaitkan '
            'dengan jumlah pokok.',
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

class _MaterialDraft {
  final nama = TextEditingController();
  final dosis = TextEditingController();
  final jumlah = TextEditingController();
  final harga = TextEditingController();
  String satuan = 'Kg';

  void dispose() {
    nama.dispose();
    dosis.dispose();
    jumlah.dispose();
    harga.dispose();
  }
}

class _MaterialEditor extends StatelessWidget {
  const _MaterialEditor({
    super.key,
    required this.draft,
    required this.kategori,
    required this.onDosisChanged,
    required this.onChanged,
    required this.onHapus,
    required this.validatorNama,
    required this.validatorJumlah,
  });

  final _MaterialDraft draft;
  final KategoriPerawatan kategori;
  final VoidCallback onDosisChanged;
  final VoidCallback onChanged;
  final VoidCallback onHapus;
  final FormFieldValidator<String> validatorNama;
  final FormFieldValidator<String> validatorJumlah;

  @override
  Widget build(BuildContext context) {
    final jumlah = parseAngka(draft.jumlah.text, anggapTitikRibuan: true) ?? 0;
    final harga = parseAngka(draft.harga.text, anggapTitikRibuan: true) ?? 0;
    final subtotal = jumlah * harga;
    final animDuration = AppMotion.reduceMotion(context)
        ? Duration.zero
        : AppMotion.medium;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: draft.nama,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (_) => onChanged(),
                  decoration: fieldDecoration(
                    label: 'Nama bahan',
                    hint: 'NPK 15-15-6-4',
                  ),
                  validator: validatorNama,
                ),
              ),
              IconButton(
                onPressed: onHapus,
                tooltip: 'Hapus material',
                icon: const Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: AppColors.danger,
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: animDuration,
            curve: AppMotion.easeOut,
            child: kategori == KategoriPerawatan.pemupukan
                ? Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: TextFormField(
                      controller: draft.dosis,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      onChanged: (_) => onDosisChanged(),
                      decoration: fieldDecoration(
                        label: 'Dosis per pokok',
                        hint: '1,5',
                        suffix: 'kg/pokok',
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: draft.jumlah,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  onChanged: (_) => onChanged(),
                  decoration: fieldDecoration(label: 'Jumlah total', hint: '0'),
                  validator: validatorJumlah,
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 108,
                child: GlassSelectFormField<String>(
                  compact: true,
                  value: draft.satuan,
                  label: 'Satuan',
                  sheetTitle: 'Pilih Satuan',
                  sheetSubtitle: 'Satuan jumlah pemakaian bahan',
                  options: [
                    for (final satuan in satuanBahan)
                      GlassSelectOption<String>(
                        value: satuan,
                        label: satuan,
                        icon: Icons.scale_rounded,
                      ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    draft.satuan = value;
                    onChanged();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: draft.harga,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  onChanged: (_) => onChanged(),
                  decoration: fieldDecoration(
                    label: 'Harga satuan',
                    hint: '0',
                    suffix: 'Rp',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: AppColors.glassSurfaceStrong,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Subtotal',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.textTertiary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        formatRupiah(subtotal),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: animDuration,
            curve: AppMotion.easeOut,
            child: (kategori == KategoriPerawatan.pemupukan && jumlah > 0)
                ? Padding(
                    padding: const EdgeInsets.only(top: 9),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.scale_rounded,
                          size: 14,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Estimasi ${(jumlah / 50).ceil()} sak (50 kg)',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
