import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum KategoriPerawatan {
  pemupukan('PEMUPUKAN', 'Pemupukan', Icons.eco_rounded, 120),
  semprotGulma('SEMPROT_GULMA', 'Semprot Gulma', Icons.water_drop_rounded, 90),
  pruning('PRUNING', 'Pruning', Icons.content_cut_rounded, 180),
  lainnya('LAINNYA', 'Lainnya', Icons.handyman_rounded, 0);

  const KategoriPerawatan(
    this.kode,
    this.label,
    this.icon,
    this.intervalDefault,
  );

  final String kode;
  final String label;
  final IconData icon;
  final int intervalDefault;

  static KategoriPerawatan fromKode(String kode) {
    return KategoriPerawatan.values.firstWhere(
      (kategori) => kategori.kode == kode,
      orElse: () => KategoriPerawatan.lainnya,
    );
  }

  Color get warna {
    switch (this) {
      case KategoriPerawatan.pemupukan:
        return AppColors.primary;
      case KategoriPerawatan.semprotGulma:
        return AppColors.info;
      case KategoriPerawatan.pruning:
        return AppColors.accent;
      case KategoriPerawatan.lainnya:
        return AppColors.textSecondary;
    }
  }

  Color get warnaLatar {
    switch (this) {
      case KategoriPerawatan.pemupukan:
        return AppColors.primaryLight;
      case KategoriPerawatan.semprotGulma:
        return AppColors.infoLight;
      case KategoriPerawatan.pruning:
        return AppColors.accentLight;
      case KategoriPerawatan.lainnya:
        return AppColors.background;
    }
  }
}

class PresetBahan {
  const PresetBahan(this.nama, this.satuan);

  final String nama;
  final String satuan;
}

const daftarPresetBahan = <PresetBahan>[
  PresetBahan('NPK', 'Kg'),
  PresetBahan('Urea', 'Kg'),
  PresetBahan('MOP/KCl', 'Kg'),
  PresetBahan('Dolomit', 'Kg'),
  PresetBahan('Kieserite', 'Kg'),
  PresetBahan('Glifosat', 'Liter'),
  PresetBahan('Paraquat', 'Liter'),
  PresetBahan('Metil Metsulfuron', 'Kg'),
];

const satuanBahan = <String>['Kg', 'Sak', 'Liter'];
