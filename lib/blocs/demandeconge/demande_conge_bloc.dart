// 📦 blocs/demandeconge/demandeconge_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '/models/conge_request.dart';
import 'package:yatastaff/blocs/demandeconge/demandeconge_event.dart';
import 'package:yatastaff/blocs/demandeconge/demandedeconge.dart';

/// ✅ Bloc principal pour la gestion des congés
class CongeBloc extends Bloc<CongeEvent, CongeState> {
  CongeBloc() : super(const CongeLoadingState()) {
    on<LoadCongesEvent>(_onLoadConges);
    on<SubmitCongeRequestEvent>(_onSubmitCongeRequest);
  }

  /// 🔹 Simulation du chargement initial des congés
  Future<void> _onLoadConges(
      LoadCongesEvent event, Emitter<CongeState> emit) async {
    emit(const CongeLoadingState());

    await Future.delayed(const Duration(seconds: 1)); // Simulation d’un appel API

    emit(CongeLoadedState(
      congesAnnuel: 4,
      totalCongesAnnuel: 7,
      congesExtra: 2,
      congeRequests: [
        CongeRequest(
          name: "Noubissi Alcime",
          type: "Congé maladie",
          period: "Du 24/09/2025 au 30/09/2025",
          duration: "5 jours",
          reason: "Mal de tête",
          status: CongeStatus.approved,
        ),
      ],
    ));
  }

  /// 🔹 Simulation d’envoi d’une nouvelle demande de congé
  void _onSubmitCongeRequest(
      SubmitCongeRequestEvent event, Emitter<CongeState> emit) {
    if (state is CongeLoadedState) {
      final currentState = state as CongeLoadedState;

      final newRequest = CongeRequest(
        name: "Noubissi Alcime",
        type: event.type,
        period: event.period,
        duration: event.duration,
        reason: event.reason,
        status: CongeStatus.pending,
      );

      final updatedRequests = List<CongeRequest>.from(currentState.congeRequests)
        ..add(newRequest);

      emit(CongeLoadedState(
        congesAnnuel: currentState.congesAnnuel,
        totalCongesAnnuel: currentState.totalCongesAnnuel,
        congesExtra: currentState.congesExtra,
        congeRequests: updatedRequests,
      ));
    }
  }
}
