import 'package:flutter/material.dart';
import 'package:yatastaff/routes.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Supprimer le bandeau "debug"
      title: 'YataStaff',
      theme: ThemeData(
        primarySwatch: Colors.amber, // Couleur principale de l'app
      ),
      initialRoute: AppRoutes.splash, // On utilise la constante splash de AppRoutes
      routes: AppRoutes.routes, // ✅ Ici on appelle bien la MAP des routes
    );
  }
}
