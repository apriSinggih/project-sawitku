import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sawitku/sawitku.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase database;

  setUpAll(() async {
    await initializeSawitku();
  });

  setUp(() {
    database = AppDatabase.forTesting();
  });

  tearDown(() async {
    await database.close();
  });

  testWidgets('versi publik default tidak menampilkan aksi cloud tambahan', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sawitku'), findsOneWidget);
    expect(find.byKey(const Key('injected_cloud_button')), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('aplikasi root dapat menyuntikkan config dan aksi header dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          sawitkuAppConfigProvider.overrideWithValue(
            const SawitkuAppConfig(
              appTitle: 'Sawitku Pro',
              subtitle: 'Cloud Backup aktif',
            ),
          ),
          dashboardHeaderActionsProvider.overrideWithValue([
            (_) => IconButton(
              key: const Key('injected_cloud_button'),
              onPressed: () {},
              icon: const Icon(Icons.cloud_outlined),
            ),
          ]),
        ],
        child: const SawitkuApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sawitku Pro'), findsOneWidget);
    expect(find.text('Cloud Backup aktif'), findsOneWidget);
    expect(find.byKey(const Key('injected_cloud_button')), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
