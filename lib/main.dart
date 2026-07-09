import 'package:app_api_rest_boutique/outils/pages/app_constants.dart';
import 'package:app_api_rest_boutique/outils/pages/page_accueil.dart';
import 'package:app_api_rest_boutique/outils/routeur.dart';
import 'package:app_api_rest_boutique/outils/theme_perso.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.nomDeApplication,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemePerso.modeclair,
      darkTheme: ThemePerso.modeSombre,
      routes: Routeur.routes,
      initialRoute: Routeur.routeInitiale,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => const PageAccueil()),
    );
  }
}
