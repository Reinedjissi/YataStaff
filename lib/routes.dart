import 'package:flutter/material.dart';

// On importe les écrans de ton application.
// ⚠️ Vérifie bien que les chemins correspondent exactement au nom des dossiers (majuscules/minuscules).
import 'presentation/home/pages/profile_screen.dart';
import 'presentation/splash/splash_screen.dart';
import 'presentation/login/login_screen.dart';
import 'presentation/home/home_screen.dart';
import 'presentation/home/pages/modification_planning.dart';


/// Cette classe centralise toutes les routes de l'application.
/// Elle permet de naviguer facilement entre les écrans avec Navigator.pushNamed()
class AppRoutes {
  // Définition des routes comme constantes pour éviter les fautes de frappe.
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String modificationPlanning = '/modification_planning'; // ✅
  static const String profil = '/profile' ;


  /// Map qui associe chaque chemin (String) à un constructeur de Widget (WidgetBuilder).
  /// Le WidgetBuilder est une fonction anonyme `(context) => Widget`
  /// qui retourne l’écran à afficher.
  static final Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    home: (context) => const HomeScreen(),
    modificationPlanning: (context) => const ModificationPlanningContent(),
    profil: (context) => const ProfilScreen(),

  };
}
