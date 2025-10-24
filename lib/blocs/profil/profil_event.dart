// ==================== profil_event.dart ====================
// Fichier contenant tous les événements du profil

import 'dart:io';

/// Classe abstraite de base pour tous les événements du profil
abstract class ProfilEvent {}

/// Événement pour charger les données du profil depuis l'API
class LoadProfilEvent extends ProfilEvent {}

/// Événement pour sélectionner une photo de profil depuis la galerie
class PickProfileImageEvent extends ProfilEvent {}

/// Événement pour mettre à jour la photo de profil
class UpdateProfileImageEvent extends ProfilEvent {
  final File imageFile;

  UpdateProfileImageEvent(this.imageFile);
}

/// Événement pour modifier le profil (ouvre le formulaire d'édition)
class EditProfilEvent extends ProfilEvent {}

/// Événement pour se déconnecter
class LogoutEvent extends ProfilEvent {}