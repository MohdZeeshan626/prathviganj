import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/l10n/app_lang.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  final language = LanguageController();
  final theme = ThemeController();
  await Future.wait([language.load(), theme.load()]);
  runApp(PrithviganjApp(language: language, theme: theme));
}

class PrithviganjApp extends StatelessWidget {
  const PrithviganjApp({
    super.key,
    required this.language,
    required this.theme,
  });

  final LanguageController language;
  final ThemeController theme;

  @override
  Widget build(BuildContext context) {
    return LanguageScope(
      controller: language,
      child: ThemeScope(
        controller: theme,
        child: ListenableBuilder(
          listenable: Listenable.merge([language, theme]),
          builder: (context, _) {
            return MaterialApp(
              title: language.l10n.t('org_name'),
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: theme.mode,
              locale: language.locale,
              supportedLocales: const [Locale('en'), Locale('hi')],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              builder: (context, child) {
                final palette = Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
                AppColors.bind(palette);
                return child ?? const SizedBox.shrink();
              },
              initialRoute: AppRoutes.splash,
              onGenerateRoute: AppRoutes.onGenerateRoute,
            );
          },
        ),
      ),
    );
  }
}
