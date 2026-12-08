import 'package:intl/intl.dart';

final NumberFormat _rupiah = NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp ',
  decimalDigits: 0,
);

final NumberFormat _decimal = NumberFormat('#,##0.##', 'id_ID');
final NumberFormat _whole = NumberFormat('#,##0', 'id_ID');

const String kNominalTersembunyi = 'Rp ••••••';
const String kNominalCompactTersembunyi = 'Rp •••';

/// Contoh: `Rp 1.250.000`.
String formatRupiah(num value) => _rupiah.format(value);

String formatRupiahPrivasi(num value, {required bool tersembunyi}) =>
    tersembunyi ? kNominalTersembunyi : formatRupiah(value);

/// Format ringkas untuk sumbu grafik / ruang sempit.
/// Contoh: `Rp 1,2 jt`, `Rp 850 rb`, `Rp 2,4 M`.
String formatRupiahCompact(num value) {
  final abs = value.abs();
  final sign = value < 0 ? '-' : '';
  if (abs >= 1000000000) {
    return '$sign Rp ${_decimal.format(abs / 1000000000)} M';
  }
  if (abs >= 1000000) {
    return '$sign Rp ${_decimal.format(abs / 1000000)} jt';
  }
  if (abs >= 1000) {
    return '$sign Rp ${_decimal.format(abs / 1000)} rb';
  }
  return '$sign Rp ${_whole.format(abs)}';
}

String formatRupiahCompactPrivasi(num value, {required bool tersembunyi}) =>
    tersembunyi ? kNominalCompactTersembunyi : formatRupiahCompact(value);

/// Angka desimal tanpa nol di belakang koma. Contoh: `1.500`, `2,5`.
String formatAngka(num value) {
  if (value == value.roundToDouble()) return _whole.format(value);
  return _decimal.format(value);
}

/// Angka untuk mengisi controller input (tanpa pemisah ribuan agar tidak
/// ambigu saat dibaca kembali). Contoh: `1500`, `2.5`.
String formatAngkaInput(num value) {
  final angka = value.toDouble();
  if (angka == angka.roundToDouble()) return angka.toStringAsFixed(0);
  return angka
      .toStringAsFixed(2)
      .replaceAll(RegExp(r'0+$'), '')
      .replaceAll(RegExp(r'\.$'), '');
}

/// Contoh: `28 Nov 2026`.
String formatTanggal(DateTime date) =>
    DateFormat('d MMM yyyy', 'id_ID').format(date);

/// Contoh: `28 Nov`.
String formatTanggalPendek(DateTime date) =>
    DateFormat('d MMM', 'id_ID').format(date);

/// Contoh: `November 2026`.
String formatBulanTahun(DateTime date) =>
    DateFormat('MMMM yyyy', 'id_ID').format(date);

/// Contoh: `Nov`.
String formatNamaBulan(DateTime date) =>
    DateFormat('MMM', 'id_ID').format(date);

String formatHari(DateTime date) => DateFormat('EEEE', 'id_ID').format(date);

DateTime dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

/// Jumlah hari kalender dari hari ini. Negatif berarti sudah lewat.
int selisihHari(DateTime target, {DateTime? dari}) {
  final today = dateOnly(dari ?? DateTime.now());
  return dateOnly(target).difference(today).inDays;
}

String formatSelisihHari(int days) {
  if (days < 0) {
    final lewat = days.abs();
    return lewat == 1 ? 'Lewat 1 hari' : 'Lewat $lewat hari';
  }
  if (days == 0) return 'Hari ini';
  if (days == 1) return 'Besok';
  return '$days hari lagi';
}

/// Parse input angka dari keyboard. Koma selalu dianggap desimal.
/// Jika [anggapTitikRibuan] aktif, titik dibaca sebagai pemisah ribuan
/// (mis. `1.500` menjadi 1500), cocok untuk nominal rupiah dan berat.
double? parseAngka(String raw, {bool anggapTitikRibuan = false}) {
  var cleaned = raw.trim().replaceAll(' ', '');
  if (cleaned.isEmpty) return null;
  if (cleaned.contains(',')) {
    cleaned = cleaned.replaceAll('.', '').replaceAll(',', '.');
    return double.tryParse(cleaned);
  }
  if (anggapTitikRibuan) {
    cleaned = cleaned.replaceAll('.', '');
  }
  return double.tryParse(cleaned);
}

int? parseBulat(String raw, {bool anggapTitikRibuan = false}) {
  final value = parseAngka(raw, anggapTitikRibuan: anggapTitikRibuan);
  if (value == null) return null;
  return value.round();
}
