// 📦 blocs/demandeconge/demandeconge_state.dart

import 'package:equatable/equatable.dart';
import '/models/conge_request.dart';

/// 🔹 Classe de base abstraite pour tous les états du Bloc
abstract class CongeState extends Equatable {
  const CongeState();

  @override
  List<Object?> get props => [];
}

/// 🔸 État de chargement
class CongeLoadingState extends CongeState {
  const CongeLoadingState();

  @override
  List<Object?> get props => [];
}

/// 🔸 État lorsque les congés sont chargés
class CongeLoadedState extends CongeState {
  final bool isLoading; // indique si les données sont en cours de chargement
  final int congesAnnuel;
  final int totalCongesAnnuel;
  final int congesExtra;
  final List<CongeRequest> congeRequests;

  const CongeLoadedState({
    this.isLoading = false,
    required this.congesAnnuel,
    required this.totalCongesAnnuel,
    required this.congesExtra,
    required this.congeRequests,
  });

  /// 🔁 Crée une copie de l’état actuel avec des modifications spécifiques
  CongeLoadedState copyWith({
    bool? isLoading,
    int? congesAnnuel,
    int? totalCongesAnnuel,
    int? congesExtra,
    List<CongeRequest>? congeRequests,
  }) {
    return CongeLoadedState(
      isLoading: isLoading ?? this.isLoading,
      congesAnnuel: congesAnnuel ?? this.congesAnnuel,
      totalCongesAnnuel: totalCongesAnnuel ?? this.totalCongesAnnuel,
      congesExtra: congesExtra ?? this.congesExtra,
      congeRequests: congeRequests ?? this.congeRequests,
    );
  }

  @override
  List<Object?> get props =>
      [isLoading, congesAnnuel, totalCongesAnnuel, congesExtra, congeRequests];
}
