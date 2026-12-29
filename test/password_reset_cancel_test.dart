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

  testWidgets('password reset rejects an invalid email without closing',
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

    await tester.tap(find.text('Şifremi unuttum'));
    await tester.pumpAndSettle();

    final resetField = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextFormField),
    );
    await tester.enterText(resetField, 'gecersiz-adres');
    await tester.tap(find.text('DEVAM ET'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Geçerli bir e-posta adresi girin.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('valid password reset email is not reported as sent without auth service',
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

    final loginEmailField = find.byType(TextFormField).first;
    await tester.enterText(loginEmailField, 'bekir@example.com');
    await tester.tap(find.text('Şifremi unuttum'));
    await tester.pumpAndSettle();

    final resetField = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextFormField),
    );
    await tester.enterText(resetField, 'new-address@example.com');
    await tester.tap(find.text('DEVAM ET'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(
      find.text('Şifre sıfırlama servisi henüz bağlanmadı.'),
      findsOneWidget,
    );
    expect(find.text('Şifre sıfırlama bağlantısı gönderildi.'), findsNothing);
    expect(
      tester.widget<TextFormField>(loginEmailField).controller!.text,
      'new-address@example.com',
    );
    expect(tester.takeException(), isNull);
  });

}
