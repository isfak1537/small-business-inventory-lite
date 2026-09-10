import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:inventory_app/main.dart';
import 'package:inventory_app/providers/inventory_provider.dart';
import 'package:inventory_app/providers/theme_provider.dart';

void main() {
  testWidgets('shows the dashboard and navigates to inventory', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => InventoryProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const InventoryApp(),
      ),
    );

    expect(find.text('Total Products'), findsOneWidget);

    await tester.tap(find.text('Inventory'));
    await tester.pumpAndSettle();

    expect(find.text('Inventory List'), findsOneWidget);
    expect(find.text('Add Product'), findsOneWidget);
  });
}
