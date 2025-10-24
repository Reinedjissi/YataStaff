// presence_state.dart
// États émis par le PresenceBloc.

import 'package:equatable/equatable.dart';

import '../../models/présence_model.dart';

abstract class PresenceState extends Equatable {
  const PresenceState();

  @override
  List<Object?> get props => [];
}

/// État initial (avant chargement)
class PresenceInitial extends PresenceState {}

/// État quand aucune donnée pour le jour sélectionné
class PresenceNoData extends PresenceState {
  final DateTime selectedDay;

  const PresenceNoData(this.selectedDay);

  @override
  List<Object?> get props => [selectedDay];
}

/// État quand on a trouvé le détail du jour
class PresenceLoaded extends PresenceState {
  final PresenceDayDetail detail;

  const PresenceLoaded(this.detail);

  @override
  List<Object?> get props => [detail];
}
