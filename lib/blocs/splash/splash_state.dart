// États possibles du SplashScreen
abstract class SplashState {}

// État initial (on démarre l'animation)
class SplashInitial extends SplashState {}

// État où on affiche le cube
class SplashShowCube extends SplashState {}

// État où on affiche le texte/logo YataStaff
class SplashShowLogo extends SplashState {}

// État final -> on passe à la page suivante
class SplashFinished extends SplashState {}
