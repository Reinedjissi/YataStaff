import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yatastaff/blocs/splash/splash.dart';


// Le BLoC reçoit les événements (SplashEvent) et envoie des états (SplashState)
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    // Quand l'événement StartSplash est reçu
    on<StartSplash>(_onStartSplash);
  }

  // Fonction appelée au lancement du splash
  Future<void> _onStartSplash(
      StartSplash event, Emitter<SplashState> emit) async {
    // 1️⃣ Afficher le cube
    emit(SplashShowCube());
    await Future.delayed(const Duration(seconds: 2)); // attendre 2 sec

    // 2️⃣ Afficher le logo texte
    emit(SplashShowLogo());
    await Future.delayed(const Duration(seconds: 2)); // attendre 2 sec

    // 3️⃣ Terminer -> rediriger
    emit(SplashFinished());
  }
}
