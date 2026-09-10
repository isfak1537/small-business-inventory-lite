import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:inventory_app/main.dart';
import 'package:inventory_app/providers/inventory_provider.dart';
import 'package:inventory_app/providers/theme_provider.dart';

void main() {
  testWidgets('Inventory app widget renders', (WidgetTester tester) async {
    final inventoryProvider = InventoryProvider();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: inventoryProvider),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const InventoryApp(),
      ),
    );

    await tester.pump();

    expect(find.byType(InventoryApp), findsOneWidget);
  });
}
