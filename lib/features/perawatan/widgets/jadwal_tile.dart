import 'package:flutter/material.dart';

import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/kategori.dart';
import '../../../core/widgets/app_widgets.dart';

class JadwalTile extends StatelessWidget {
  const JadwalTile({
    super.key,
    required this.jadwal,
    this.tampilkanBlok = true,
    this.onTap,
  });

  final JadwalPerawatan jadwal;
  final bool tampilkanBlok;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final kategori = KategoriPerawatan.fromKode(jadwal.kategori);
    final sisaHari = selisihHari(jadwal.tanggalBerikutnya);

    final (label, warna, latar) = switch (sisaHari) {
      < 0 => (
        formatSelisihHari(sisaHari),
        AppColors.danger,
        AppColors.dangerLight,
      ),
      <= 7 => (
        formatSelisihHari(sisaHari),
        AppColors.accent,
        AppColors.accentLight,
      ),
      _ => (
        formatTanggal(jadwal.tanggalBerikutnya),
        AppColors.primary,
        AppColors.primaryLight,
      ),
    };

    return AppCard(
      padding: const EdgeInsets.all(13),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 3,
            height: 36,
            decoration: BoxDecoration(
              color: warna,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: kategori.warnaLatar,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(kategori.icon, color: kategori.warna, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kategori.label,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    if (tampilkanBlok) jadwal.blok.namaBlok,
                    'Tiap ${jadwal.intervalHari} hari',
                  ].join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusBadge(label: label, color: warna, background: latar),
              const SizedBox(height: 4),
              Text(
                formatTanggalPendek(jadwal.tanggalBerikutnya),
                style: const TextStyle(
                  fontSize: 10.5,
                  color: AppColors.textTertiary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
