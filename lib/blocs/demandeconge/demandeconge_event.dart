// 📦 blocs/demandeconge/demandeconge_event.dart

import 'package:equatable/equatable.dart';

/// 🔹 Classe de base pour tous les événements de congé
abstract class CongeEvent extends Equatable {
  const CongeEvent();

  @override
  List<Object?> get props => [];
}

/// 🔹 Événement : chargement de la liste des congés
class LoadCongesEvent extends CongeEvent {}

/// 🔹 Événement : soumission d’une demande de congé
class SubmitCongeRequestEvent extends CongeEvent {
  final String type;
  final String period;
  final String duration;
  final String reason;

  const SubmitCongeRequestEvent({
    required this.type,
    required this.period,
    required this.duration,
    required this.reason,
  });

  @override
  List<Object?> get props => [type, period, duration, reason];
}
