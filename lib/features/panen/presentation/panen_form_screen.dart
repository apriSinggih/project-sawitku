import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../blok_lahan/presentation/blok_form_screen.dart';
import '../../blok_lahan/providers/blok_providers.dart';

class PanenFormScreen extends ConsumerStatefulWidget {
  const PanenFormScreen({super.key, this.blokAwal});

  final BlokKebun? blokAwal;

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

  @override
  void initState() {
    super.initState();
    _tanggal = dateOnly(DateTime.now());
    _tanggalTeks = TextEditingController(text: formatTanggal(_tanggal));
    _blokId = widget.blokAwal?.id;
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
      await ref
          .read(appDatabaseProvider)
          .panenDao
          .insertPanen(
            LogPanenCompanion.insert(
              blokId: blokId,
              tanggal: _tanggal,
              jumlahJanjang: _jumlahJanjang,
              beratKg: _beratKg,
              hargaPerKg: _hargaKg,
              biayaPanen: _biayaPanen,
            ),
          );
      if (!mounted) return;
      showAppSnackBar(context, 'Catatan panen berhasil disimpan');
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

    return Scaffold(
      appBar: AppBar(title: const Text('Catat Panen')),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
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
                : const Icon(Icons.save_outlined),
            label: Text(_menyimpan ? 'Menyimpan...' : 'Simpan Panen'),
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const SectionHeader(
              title: 'Detail Panen',
              subtitle: 'Blok dan tanggal pengambilan TBS',
            ),
            AppCard(
              child: Column(
                children: [
                  if (blok.isEmpty)
                    _PeringatanBlokKosong()
                  else
                    DropdownButtonFormField<int>(
                      initialValue: blokIdTerpilih,
                      decoration: fieldDecoration(
                        label: 'Blok lahan',
                        icon: Icons.landscape_outlined,
                      ),
                      hint: const Text('Pilih blok'),
                      items: [
                        for (final item in blok)
                          DropdownMenuItem(
                            value: item.id,
                            child: Text(
                              item.namaBlok,
                              overflow: TextOverflow.ellipsis,
                            ),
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
                      icon: Icons.calendar_today_outlined,
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(
              title: 'Hasil Timbangan',
              subtitle: 'Berat dan harga TBS saat panen',
            ),
            AppCard(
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
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _RingkasanItem(
                          label: 'BJR',
                          value: '${formatAngka(_bjr)} kg',
                        ),
                      ),
                      Expanded(
                        child: _RingkasanItem(
                          label: 'Tonase',
                          value: '${formatAngka(_beratKg / 1000)} ton',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(color: Colors.white24, height: 1),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _RingkasanItem(
                          label: 'Pendapatan',
                          value: formatRupiah(_pendapatan),
                        ),
                      ),
                      Expanded(
                        child: _RingkasanItem(
                          label: 'Profit',
                          value: formatRupiah(_profit),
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
    );
  }
}

class _RingkasanItem extends StatelessWidget {
  const _RingkasanItem({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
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
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: highlight ? const Color(0xFFFFD180) : Colors.white,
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
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.accentLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
      ),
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
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const BlokFormScreen()),
            ),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
              backgroundColor: AppColors.accent,
            ),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Tambah Blok'),
          ),
        ],
      ),
    );
  }
}
