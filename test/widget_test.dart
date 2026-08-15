import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prathviganj/core/l10n/app_lang.dart';
import 'package:prathviganj/core/theme/theme_controller.dart';
import 'package:prathviganj/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App boots to splash then shell home', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final language = LanguageController();
    final theme = ThemeController();
    await language.load();
    await theme.load();

    await tester.pumpWidget(PrithviganjApp(language: language, theme: theme));
    expect(find.byType(Image), findsWidgets);

    await tester.pump(const Duration(milliseconds: 3000));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Citizen Services'), findsOneWidget);
  });
}
