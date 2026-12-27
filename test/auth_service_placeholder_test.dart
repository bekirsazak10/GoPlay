import 'package:flutter_test/flutter_test.dart';
import 'package:gotrendy/screens/auth_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('valid login form clearly reports that auth is not connected',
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

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'bekir@example.com');
    await tester.enterText(fields.at(1), 'Secret123!');

    tester.testTextInput.hide();
    await tester.pump();

    await tester.tap(find.text('GİRİŞ YAP'));
    await tester.pump();

    expect(
      find.text('Form hazır. Giriş servisi henüz bağlanmadı.'),
      findsOneWidget,
    );
    expect(find.text('Giriş başarılı.'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
