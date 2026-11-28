// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:sawitku/main.dart';

void main() {
  testWidgets('shows the four main sections and switches tabs', (tester) async {
    await tester.pumpWidget(const SawitkuApp());

    expect(find.text('Dashboard'), findsWidgets);
    expect(find.text('Perawatan'), findsOneWidget);
    expect(find.text('Panen'), findsOneWidget);
    expect(find.text('Blok Lahan'), findsOneWidget);

    await tester.tap(find.text('Panen').last);
    await tester.pumpAndSettle();

    expect(find.text('Panen'), findsWidgets);
    expect(find.text('Fondasi Sawitku siap'), findsOneWidget);
  });
}
