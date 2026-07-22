import 'package:app_mvvm_ingc_dfe/utils/page_compteur.dart';
import 'package:app_mvvm_ingc_dfe/utils/page_profil.dart';
import 'package:app_mvvm_ingc_dfe/views/page_accueil.dart';
import 'package:flutter/cupertino.dart';

abstract class Routeur {
  static const String routeInitiale = '/page-accueil';
  static final Map<String, WidgetBuilder> routes = {
   routeInitiale: (context) => PageAccueil(),
   '/page-profil': (context) => PageProfil(),
   '/page-compteur': (context) => PageCompteur(),

  };
  
}