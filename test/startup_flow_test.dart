import 'package:flutter_test/flutter_test.dart';
import 'package:gotrendy/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('GoPlay startup flow', () {
    testWidgets('welcome screen opens the authentication screen after splash',
        (tester) async {
      await tester.pumpWidget(const GoTrendyApp());

      expect(find.text(appName), findsOneWidget);
      expect(find.text('HOŞ GELDİNİZ'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 3200));
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Tekrar hoş geldiniz'), findsOneWidget);
      expect(find.text('GİRİŞ YAP'), findsOneWidget);
    });

    testWidgets('disposing the welcome screen cancels its navigation timer',
        (tester) async {
      await tester.pumpWidget(const GoTrendyApp());
      await tester.pumpWidget(const SizedBox.shrink());

      await tester.pump(const Duration(seconds: 4));

      expect(find.text('HOŞ GELDİNİZ'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}
