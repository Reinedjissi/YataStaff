import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yatastaff/blocs/cong%C3%A9/conge.dart';
import 'package:yatastaff/models/conge_request.dart';


/// ✅ Bloc pour gérer la logique métier de la page Congés
class CongeBloc extends Bloc<CongeEvent, CongeState> {
  CongeBloc() : super(const CongeState()) {
    on<LoadCongesEvent>(_onLoadConges);
    on<SelectDayEvent>(_onSelectDay);
  }

  /// 🔹 Chargement des données (simulées ici)
  void _onLoadConges(LoadCongesEvent event, Emitter<CongeState> emit) async {
    emit(state.copyWith(isLoading: true));
    await Future.delayed(const Duration(seconds: 1)); // simulation

    // Exemple de données mock
    final data = [
      CongeRequest(
        name: 'Noubissi Alcime',
        type: 'Congé maladie',
        period: 'Du 24/09/2025 au 30/09/2025',
        duration: '5 jours',
        reason: 'Mal de tête',
        status: CongeStatus.approved,
      ),
    ];

    emit(state.copyWith(isLoading: false, congeRequests: data));
  }

  /// 🔹 Lorsqu’un jour est sélectionné dans le calendrier
  void _onSelectDay(SelectDayEvent event, Emitter<CongeState> emit) {
    emit(state.copyWith(selectedDay: event.selectedDay));
  }
}
