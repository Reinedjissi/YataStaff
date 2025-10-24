// presence_bloc.dart
// BLoC qui contient la logique de sélection d'un jour et la recherche des données.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yatastaff/models/pr%C3%A9sence_model.dart';
import 'presence_event.dart';
import 'presence_state.dart';

class PresenceBloc extends Bloc<PresenceEvent, PresenceState> {
  PresenceBloc() : super(PresenceInitial()) {
    on<LoadPresenceData>(_onLoadPresenceData);
    on<SelectDayEvent>(_onSelectDay);
  }

  // --- Données simulées (remplacer par Firestore dans le futur)
  // Clé : date normalisée (année, mois, jour)
  final Map<DateTime, PresenceDayDetail> _mockData = {
    DateTime(2025, 10, 1): PresenceDayDetail(
      date: DateTime(2025, 10, 1),
      type: PresenceType.present,
      heureArrivee: '08:00',
      heureDepart: '16:00',
      motif: null,
    ),
    DateTime(2025, 10, 2): PresenceDayDetail(
      date: DateTime(2025, 10, 2),
      type: PresenceType.justified,
      heureArrivee: '--',
      heureDepart: '--',
      motif: 'Maladie (certificat fourni)',
    ),
    DateTime(2025, 10, 9): PresenceDayDetail(
      date: DateTime(2025, 10, 9),
      type: PresenceType.absent,
      heureArrivee: '--',
      heureDepart: '--',
      motif: null,
    ),
    DateTime(2025, 10, 11): PresenceDayDetail(
      date: DateTime(2025, 10, 11),
      type: PresenceType.justifiedAbsence,
      heureArrivee: '--',
      heureDepart: '--',
      motif: 'Autorisation spéciale',
    ),
    DateTime(2025, 10, 14): PresenceDayDetail(
      date: DateTime(2025, 10, 14),
      type: PresenceType.late,
      heureArrivee: '09:15',
      heureDepart: '17:00',
      motif: 'Problème de transport',
    ),
  };

  // Handler pour LoadPresenceData
  Future<void> _onLoadPresenceData(LoadPresenceData event, Emitter<PresenceState> emit) async {
    // Pour l'instant : on garde l'état initial.
    // Ici on pourrait charger le calendrier global, résumer des stats, etc.
    // Si on voulait envoyer un état contenant l'ensemble des jours, il faudrait ajouter un état dédié.
    emit(PresenceInitial());
  }

  // Handler pour SelectDayEvent
  Future<void> _onSelectDay(SelectDayEvent event, Emitter<PresenceState> emit) async {
    final date = DateTime(event.selectedDay.year, event.selectedDay.month, event.selectedDay.day);
    final detail = _mockData[date];

    if (detail != null) {
      emit(PresenceLoaded(detail));
    } else {
      emit(PresenceNoData(date));
    }
  }

  // --- Méthode utilitaire si tu veux exposer les données (ex: calendrier coloré)
  Map<DateTime, PresenceDayDetail> get mockData => _mockData;
}
