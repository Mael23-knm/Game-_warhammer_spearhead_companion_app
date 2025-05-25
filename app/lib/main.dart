import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/l10n/generated/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'routing/router.dart';
import 'ui/core/theme/theme.dart';

import 'ui/ingame/game_lobby_page.dart';
import 'ui/ingame/who_begins_page.dart';
import 'ui/core/ui/titlebar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(
    home: const WhoBeginsPage(),
    theme: AppTheme.darkTheme, // Globale Theme-Einbindung
    localizationsDelegates: [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: [Locale('en'), Locale('de')],
  ));
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      restorationScopeId: 'app',
      localizationsDelegates: [
        AppLocalizations.delegate, 
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale('en'), Locale('de')],
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      title: 'Warhammer Spearhead Companion App',
      routerConfig: router, 
      debugShowCheckedModeBanner: false,
    );
  }
  }

