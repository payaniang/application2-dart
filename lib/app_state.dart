import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppState extends ChangeNotifier {
  static final AppState _singleton = AppState._internal();

  AppState._internal();

  factory AppState() => _singleton;

  ThemeMode? themeChoisi;

  // Notifier tous les widgets abonnés
  void update(VoidCallback callback) {
    callback();
    notifyListeners(); // rebuilder toutes les pages abonnées
  }
}
