import 'package:flutter_test/flutter_test.dart';
import 'package:cooltchop/main.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const CooltchopApp());
    expect(find.text('Commandes'), findsOneWidget);
  });
}
