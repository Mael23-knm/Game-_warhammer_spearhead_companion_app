import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestatetestdata.dart';
import 'package:warhammer_spearhead_companion_app/data/wikitestdata.dart';
import 'package:warhammer_spearhead_companion_app/l10n/generated/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'routing/router.dart';
import 'ui/core/theme/theme.dart';
import 'package:warhammer_spearhead_companion_app/data/localplayerprovider.dart';

void main() async {
  // is needed to set up Flutter's internal bindings (like the scheduler and platform channels) before any platform-specific or async operations are started. These bindings are crucial for Flutter to properly interact with native code, handle asynchronous operations, and manage the widget tree.
  WidgetsFlutterBinding.ensureInitialized();

  FactionRepository factionRepository;

  // official way to check for debug mode
  // if(kDebugMode){
  bool debug = false;

  // TODO make more elegant
  if (debug) {
    // load from dart file with gibberish data
    factionRepository = FactionRepository(initialFactions: wikiTestData);
  } else {
    // load data from json file
    factionRepository = await FactionRepository.fromJson();
  }

  runApp(
    MultiProvider(
      providers: [
        Provider<FactionRepository>.value(value: factionRepository),
        Provider<GameStateRepository>(
          create: (_) => GameStateRepository(initialGameState: gameStateTest),
        ),
        ChangeNotifierProvider<LocalPlayerProvider>(
          create: (_) => LocalPlayerProvider(),
        ),
      ],
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = createRouter(context);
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
