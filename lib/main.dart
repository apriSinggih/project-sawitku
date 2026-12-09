import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/sawitku_app.dart';

export 'app/sawitku_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeSawitku();
  runApp(const ProviderScope(child: SawitkuApp()));
}
