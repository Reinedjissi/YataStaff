import 'package:equatable/equatable.dart';


/// 🔹 Classe de base pour tous les événements de congé
abstract class CongeEvent extends Equatable {
  const CongeEvent();

  @override
  List<Object?> get props => [];
}

/// 🔹 Événement : chargement de la liste des congés
class LoadCongesEvent extends CongeEvent {}

/// 🔹 Événement : sélection d’un jour dans le calendrier
class SelectDayEvent extends CongeEvent {
  final DateTime selectedDay;

  const SelectDayEvent(this.selectedDay);

  @override
  List<Object?> get props => [selectedDay];
}
