import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gotrendy/screens/auth_screen.dart';

void main() {
  testWidgets('cancelling password reset keeps the login email unchanged',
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

    final emailField = find.byType(TextFormField).first;
    await tester.enterText(emailField, 'bekir@example.com');
    await tester.tap(find.text('Şifremi unuttum'));
    await tester.pumpAndSettle();

    final resetField = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextFormField),
    );
    await tester.enterText(resetField, 'different@example.com');
    await tester.tap(find.text('VAZGEÇ'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(
      tester.widget<TextFormField>(emailField).controller!.text,
      'bekir@example.com',
    );
    expect(tester.takeException(), isNull);
  });
}
