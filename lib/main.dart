import 'package:app_mvvm_ingc_dfe/app_state.dart';
import 'package:app_mvvm_ingc_dfe/utils/routeur.dart';
import 'package:app_mvvm_ingc_dfe/utils/theme_perso.dart';
import 'package:app_mvvm_ingc_dfe/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  AppState appState = AppState();
  runApp(
    ChangeNotifierProvider(
      //create: (context) => AppState(),
      create: (context) => appState,
      child: MonApplication(),
    ), // ChangeNotifierProvider
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),

      locale: Locale('fr', 'FR'),
      supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,

      // la selection du theme
      themeMode: appState.themeChoisi ?? ThemeMode.system,
    );
  }
}
