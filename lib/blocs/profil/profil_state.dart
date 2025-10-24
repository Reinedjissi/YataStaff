// ==================== profil_state.dart ====================
// Fichier contenant tous les états possibles du profil

import 'dart:io';

/// Classe abstraite de base pour tous les états du profil
abstract class ProfilState {}

/// État initial du profil (avant le chargement)
class ProfilInitial extends ProfilState {}

/// État de chargement des données du profil
class ProfilLoading extends ProfilState {}

/// État quand les données du profil sont chargées avec succès
class ProfilLoaded extends ProfilState {
  final String nom;
  final String prenom;
  final String email;
  final String telephone;
  final String poste;
  final String dateEmbauche;
  final String? photoUrl; // URL de la photo depuis le serveur (null si pas de photo)
  final File? localImage; // Image locale sélectionnée (avant upload)
  final String statut; // "Actif" ou autre

  ProfilLoaded({
    required this.nom,
    required this.prenom,
    required this.email,
    required this.telephone,
    required this.poste,
    required this.dateEmbauche,
    this.photoUrl,
    this.localImage,
    this.statut = 'Actif',
  });

  /// Méthode pour obtenir les initiales (ex: "Noubissi Alcime" -> "NA")
  String get initiales {
    final firstInitial = nom.isNotEmpty ? nom[0].toUpperCase() : '';
    final lastInitial = prenom.isNotEmpty ? prenom[0].toUpperCase() : '';
    return '$firstInitial$lastInitial';
  }

  /// Méthode pour obtenir le nom complet
  String get nomComplet => '$nom $prenom';

  /// Méthode pour créer une copie avec des modifications
  ProfilLoaded copyWith({
    String? nom,
    String? prenom,
    String? email,
    String? telephone,
    String? poste,
    String? dateEmbauche,
    String? photoUrl,
    File? localImage,
    String? statut,
  }) {
    return ProfilLoaded(
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      poste: poste ?? this.poste,
      dateEmbauche: dateEmbauche ?? this.dateEmbauche,
      photoUrl: photoUrl ?? this.photoUrl,
      localImage: localImage ?? this.localImage,
      statut: statut ?? this.statut,
    );
  }
}

/// État d'erreur lors du chargement du profil
class ProfilError extends ProfilState {
  final String message;

  ProfilError(this.message);
}

/// État pendant l'upload de la photo
class ProfilImageUploading extends ProfilState {}

/// État quand la photo a été uploadée avec succès
class ProfilImageUploaded extends ProfilState {
  final String photoUrl;

  ProfilImageUploaded(this.photoUrl);
}