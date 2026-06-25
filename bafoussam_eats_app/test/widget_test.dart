import 'package:bafoussam_eats_app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the public home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const BafoussamApp());

    expect(find.text('Bafoussam Eats'), findsOneWidget);
    expect(find.text('Decouvrez les saveurs du restaurant'), findsOneWidget);
    expect(find.text('Catalogue des plats'), findsOneWidget);
    expect(find.text('Poulet Roti'), findsOneWidget);
  });

  testWidgets('opens the checkout screen from the cart flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BafoussamApp());

    await tester.tap(find.text('Ajouter').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Panier'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Poursuivre la commande'));
    await tester.pumpAndSettle();

    expect(find.text('Commande'), findsOneWidget);
  });
}
