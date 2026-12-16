import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gotrendy/screens/auth_screen.dart';

void main() {
  testWidgets('switching auth modes keeps email but clears passwords',
      (tester) async {
    tester.view.physicalSize = const Size(900, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AuthScreen(brandName: 'GoPlay'),
      ),
    );

    var fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'bekir@example.com');
    await tester.enterText(fields.at(1), 'Secret123!');

    await tester.testTextInput.hide();
    await tester.pumpAndSettle();
    final registrationTab = find.bySemanticsLabel('Kayıt ol');
    await tester.ensureVisible(registrationTab);
    await tester.tap(registrationTab);
    await tester.pumpAndSettle();

    fields = find.byType(TextFormField);
    expect(
      tester.widget<TextFormField>(fields.at(1)).controller!.text,
      'bekir@example.com',
    );
    expect(
      tester.widget<TextFormField>(fields.at(2)).controller!.text,
      isEmpty,
    );

    await tester.testTextInput.hide();
    await tester.pumpAndSettle();
    final loginTab = find.bySemanticsLabel('Giriş yap');
    await tester.ensureVisible(loginTab);
    await tester.tap(loginTab);
    await tester.pumpAndSettle();

    fields = find.byType(TextFormField);
    expect(
      tester.widget<TextFormField>(fields.at(0)).controller!.text,
      'bekir@example.com',
    );
    expect(
      tester.widget<TextFormField>(fields.at(1)).controller!.text,
      isEmpty,
    );
    expect(tester.takeException(), isNull);
  });
}
