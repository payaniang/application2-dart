import 'package:app_mvvm_ingc_dfe/app_state.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(
            onPressed: () {
              print("Passe en mode clair");
              AppState().themeChoisi = ThemeMode.light; // Modification de la variable
              AppState().update(() {});
            },
            icon: Icon(Icons.light_mode),
          ), // IconButton
          IconButton(
            onPressed: () {
              print("Passer en mode sombre");
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: Icon(Icons.dark_mode),
          ), // IconButton
        ],
      ), // AppBar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("Contenu de la page d'accueil")],
        ), // Column
      ), // Center
    ); // Scaffold
  }
}
