import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:emberlane/main.dart';

void main() {
  testWidgets('mobile takeaway and account preview', (t) async {
    t.view.physicalSize = const Size(360, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await (FontLoader(
      'Archivo',
    )..addFont(rootBundle.load('assets/Archivo.ttf'))).load();
    await t.pumpWidget(const Emberlane());
    await t.tap(find.text('Takeaway'));
    await t.pumpAndSettle();
    expect(find.textContaining('Save ₹40'), findsOneWidget);
    await t.tap(find.text('Sign up'));
    await t.pumpAndSettle();
    await t.tap(find.text('Create account').last);
    await t.pumpAndSettle();
    expect(find.text('Enter a valid email'), findsOneWidget);
    await t.enterText(find.byType(TextFormField).first, 'test@example.com');
    await t.enterText(find.byType(TextFormField).last, 'example123');
    await t.tap(find.text('Create account').last);
    await t.pumpAndSettle();
    expect(find.text('Log out'), findsOneWidget);
    await t.ensureVisible(find.text("Veg"));
    await t.pumpAndSettle();
    await t.tap(find.text("Veg"));
    await t.pumpAndSettle();
    expect(find.text("Chicken Kathi Roll"), findsNothing);
    await t.ensureVisible(find.text("Paneer Tikka"));
    await t.tap(find.text("Paneer Tikka"));
    await t.pumpAndSettle();
    expect(find.text("₹239"), findsOneWidget);
  });
}
