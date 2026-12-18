import 'package:flutter_test/flutter_test.dart';
import 'package:library_web/main.dart';

void main() {
  testWidgets('KITABI app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const KitabiApp());

    expect(find.text('Library Admin Portal'), findsOneWidget);
  });
}
