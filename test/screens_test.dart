import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:emberlane/main.dart';

void main() {
  testWidgets('screens', (t) async {
    t.view.physicalSize = const Size(390, 2260);
    t.view.devicePixelRatio = 1;
    await (FontLoader(
      'Archivo',
    )..addFont(rootBundle.load('assets/Archivo.ttf'))).load();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
    await t.pumpWidget(const Emberlane());
    await t.runAsync(() async {
      await precacheImage(
        const AssetImage('assets/menu.png'),
        t.element(find.byType(Home)),
      );
      await precacheImage(
        const AssetImage('assets/dum.png'),
        t.element(find.byType(Home)),
      );
    });
    await t.pumpAndSettle();
    for (final name in ['Emberlane', 'Signup', 'Login']) {
      if (name == 'Signup') {
        t.view.physicalSize = const Size(390, 1100);
        await t.pumpAndSettle();
      }
      if (name == 'Signup') await t.tap(find.text('Sign up'));
      if (name == 'Login') await t.tap(find.text('Already registered? Log in'));
      await t.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('../$name.png'),
      );
    }
  });
}
