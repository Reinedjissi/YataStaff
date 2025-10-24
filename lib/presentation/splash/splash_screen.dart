import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yatastaff/blocs/splash/splash.dart';


/// SplashScreen animé :
///  - cube : zoom-in (agrandit) + fade-out
///  - yatastaff : zoom-in (depuis un peu plus petit) + fade-in
///  - les deux se chevauchent (logo apparaît pendant la fin du cube)
///  - vitesse : moyenne (durations réglées ci-dessous)
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Durées/temps — ajustables
  static const Duration _cubeDuration = Duration(milliseconds: 1400);
  static const Duration _logoDuration = Duration(milliseconds: 1200);
  static const Duration _logoDelay = Duration(milliseconds: 700); // démarrage logo pendant cube

  late final AnimationController _cubeController;
  late final Animation<double> _cubeScale;
  late final Animation<double> _cubeOpacity;

  late final AnimationController _logoController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;

  @override
  void initState() {
    super.initState();

    // --- cube controller & animations (zoom-in + fade-out) ---
    _cubeController = AnimationController(vsync: this, duration: _cubeDuration);
    // scale : 1.0 -> 1.6 (zoom-in)
    _cubeScale = Tween<double>(begin: 1.0, end: 1.6).animate(
      CurvedAnimation(parent: _cubeController, curve: Curves.easeInOut),
    );
    // opacity : reste opaque au début puis s'éteint progressivement
    _cubeOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _cubeController, curve: const Interval(0.35, 1.0, curve: Curves.easeIn)),
    );

    // --- logo controller & animations (zoom-in small->normal + fade-in) ---
    _logoController = AnimationController(vsync: this, duration: _logoDuration);
    // logo démarre légèrement petit (0.9) et zoom à 1.0 (zoom-in subtil)
    _logoScale = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );
    // opacity : 0 -> 1
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeIn),
    );

    // NOTE:
    // On démarre les animations *après* le premier frame pour s'assurer que le
    // context et le BlocProvider (si tu l'utilises dans build) existent.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Démarre le cube
      _cubeController.forward();

      // Démarre le logo avec un retard pour qu'il apparaisse pendant la fin du cube
      Future.delayed(_logoDelay, () {
        if (mounted) _logoController.forward();
      });

      // Quand toutes les animations sont finies, naviguer (ou informer le Bloc)
      final totalWait = _logoDelay + _logoDuration + const Duration(milliseconds: 200);
      Future.delayed(totalWait, () {
        if (!mounted) return;
        // Si tu veux utiliser ton SplashBloc pour la redirection, utilise-le ici :
        // context.read<SplashBloc>().add(StartSplash());
        // Pour éviter dépendances, on peut naviguer directement :
        Navigator.pushReplacementNamed(context, '/login');
      });
    });
  }

  @override
  void dispose() {
    _cubeController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Exemple avec BlocProvider local : si tu préfères gérer SplashBloc au top-level,
    // supprime ce BlocProvider et fournis-le depuis main.dart.
    return BlocProvider(
      create: (_) => SplashBloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // LOGO (YataStaff) — placé en dessous pour apparaître au-dessus via opacity
              AnimatedBuilder(
                animation: _logoController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _logoOpacity.value,
                    child: Transform.scale(
                      scale: _logoScale.value,
                      child: child,
                    ),
                  );
                },
                child: Image.asset(
                  'assets/images/yatastaff.png',
                  width: 220,
                  fit: BoxFit.contain, // important pour éviter déformation
                ),
              ),

              // CUBE (au-dessus initialement) — zoom-in + fade-out
              AnimatedBuilder(
                animation: _cubeController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _cubeOpacity.value,
                    child: Transform.scale(
                      scale: _cubeScale.value,
                      child: child,
                    ),
                  );
                },
                child: Image.asset(
                  'assets/images/cube.png',
                  width: 150,
                  fit: BoxFit.contain, // conserver ratio d'origine (pas de stretch)
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
