
// ==================== profil_bloc.dart ====================
// Fichier contenant la logique métier (BLoC) du profil

import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yatastaff/blocs/profil/profil_event.dart';
import 'package:yatastaff/blocs/profil/profil_state.dart';

/// BLoC pour gérer l'état et la logique du profil
class ProfilBloc extends Bloc<ProfilEvent, ProfilState> {
  final ImagePicker _imagePicker = ImagePicker();

  /// Constructeur : initialise avec l'état initial
  ProfilBloc() : super(ProfilInitial()) {
    // Enregistrer les handlers pour chaque événement
    on<LoadProfilEvent>(_onLoadProfil);
    on<PickProfileImageEvent>(_onPickProfileImage);
    on<UpdateProfileImageEvent>(_onUpdateProfileImage);
    on<EditProfilEvent>(_onEditProfil);
    on<LogoutEvent>(_onLogout);
  }

  /// Handler pour charger les données du profil
  Future<void> _onLoadProfil(
      LoadProfilEvent event,
      Emitter<ProfilState> emit,
      ) async {
    emit(ProfilLoading());

    try {
      // Simuler un appel API (remplacer par votre vraie API)
      await Future.delayed(const Duration(seconds: 1));

      // Données de test (à remplacer par les vraies données de l'API)
      emit(ProfilLoaded(
        nom: 'Noubissi',
        prenom: 'Alcime',
        email: 'Yata@gmail.com',
        telephone: '+237 6 - 93-20-00-25',
        poste: 'Développeur YATA-EXPERTS',
        dateEmbauche: '12/10/2025',
        photoUrl: null, // null = pas de photo, afficher les initiales
        statut: 'Actif',
      ));
    } catch (e) {
      emit(ProfilError('Erreur lors du chargement du profil: $e'));
    }
  }

  /// Handler pour sélectionner une image depuis la galerie
  Future<void> _onPickProfileImage(
      PickProfileImageEvent event,
      Emitter<ProfilState> emit,
      ) async {
    try {
      // Ouvrir la galerie du téléphone
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800, // Limiter la taille pour optimiser
        maxHeight: 800,
        imageQuality: 85, // Qualité de l'image (0-100)
      );

      if (pickedFile != null) {
        final File imageFile = File(pickedFile.path);

        // Mettre à jour l'état avec l'image locale
        if (state is ProfilLoaded) {
          final currentState = state as ProfilLoaded;
          emit(currentState.copyWith(localImage: imageFile));

          // Automatiquement uploader l'image
          add(UpdateProfileImageEvent(imageFile));
        }
      }
    } catch (e) {
      emit(ProfilError('Erreur lors de la sélection de l\'image: $e'));
    }
  }

  /// Handler pour uploader la photo de profil vers le serveur
  Future<void> _onUpdateProfileImage(
      UpdateProfileImageEvent event,
      Emitter<ProfilState> emit,
      ) async {
    if (state is! ProfilLoaded) return;

    final currentState = state as ProfilLoaded;
    emit(ProfilImageUploading());

    try {
      // Simuler l'upload vers l'API (remplacer par votre vraie API)
      await Future.delayed(const Duration(seconds: 2));

      // Simuler l'URL retournée par le serveur
      const String uploadedUrl = 'https://example.com/photos/user123.jpg';

      // Mettre à jour l'état avec la nouvelle URL
      emit(currentState.copyWith(
        photoUrl: uploadedUrl,
        localImage: event.imageFile, // Garder l'image locale pour l'affichage immédiat
      ));

      emit(ProfilImageUploaded(uploadedUrl));

      // Retourner à l'état chargé avec la nouvelle photo
      emit(currentState.copyWith(
        photoUrl: uploadedUrl,
        localImage: event.imageFile,
      ));
    } catch (e) {
      emit(ProfilError('Erreur lors de l\'upload de l\'image: $e'));
      // Restaurer l'état précédent en cas d'erreur
      emit(currentState);
    }
  }

  /// Handler pour éditer le profil
  Future<void> _onEditProfil(
      EditProfilEvent event,
      Emitter<ProfilState> emit,
      ) async {
    // Logique pour ouvrir le formulaire d'édition
    // Cette logique sera gérée dans le widget (navigation)
  }

  /// Handler pour la déconnexion
  Future<void> _onLogout(
      LogoutEvent event,
      Emitter<ProfilState> emit,
      ) async {
    // Logique de déconnexion (clear token, etc.)
    emit(ProfilInitial());
  }
}
