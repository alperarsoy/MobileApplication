import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App renders DiscoverScreen on launch', (WidgetTester tester) async {
    await tester.pumpWidget(const MiniCatalogueApp());

    expect(find.text('Discover'), findsOneWidget);
  });
}
