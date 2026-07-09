import 'package:app_api_rest_boutique/outils/pages/page_compteur.dart';
import 'package:app_api_rest_boutique/outils/pages/page_accueil.dart';
import 'package:app_api_rest_boutique/outils/pages/page_boutique.dart';
import 'package:app_api_rest_boutique/outils/pages/page_detail.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = '/page-compteur';
  static final Map<String, WidgetBuilder> routes = {
    '/page-compteur': (context) => PageCompteur(),
    '/page-accueil': (context) => PageAccueil(),
    '/page-detail': (context) => const PageDetail(
          name: 'Nom',
          email: 'user@example.com',
          avatarUrl: 'assets/images/user1.svg',
          phone: '+212 600 000 000',
        ),
    '/page-boutique': (context) => const PageBoutique(),
  };
}