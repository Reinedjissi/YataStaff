// presence_event.dart
// Événements consommés par le PresenceBloc.

import 'package:equatable/equatable.dart';

abstract class PresenceEvent extends Equatable {
  const PresenceEvent();

  @override
  List<Object?> get props => [];
}

/// Appelé au démarrage de la page pour charger les données (simulées / firebase)
class LoadPresenceData extends PresenceEvent {
  const LoadPresenceData();
}

/// Appelé quand l'utilisateur clique sur un jour du calendrier
class SelectDayEvent extends PresenceEvent {
  final DateTime selectedDay;

  const SelectDayEvent(this.selectedDay);

  @override
  List<Object?> get props => [selectedDay];
}
