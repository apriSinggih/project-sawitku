import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cloud_backup_service.dart';

/// Provider layanan cadangan cloud; bernilai `null` pada versi offline publik.
final cloudBackupServiceProvider = Provider<CloudBackupService?>((ref) => null);
