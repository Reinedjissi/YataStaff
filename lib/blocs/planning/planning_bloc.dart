import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yatastaff/blocs/planning/planning.dart';
import 'package:flutter/material.dart';
import 'package:yatastaff/models/chart_data.dart';

/// ⚙️ Bloc minimal pour gérer les statistiques du planning
class PlanningBloc extends Bloc<PlanningEvent, PlanningState> {
  PlanningBloc() : super(const PlanningState()) {
    on<LoadPlanningEvent>(_onLoadPlanning);
  }

  /// 🔹 Simulation du chargement de données
  Future<void> _onLoadPlanning(
      LoadPlanningEvent event, Emitter<PlanningState> emit) async {
    emit(state.copyWith(isLoading: true));

    await Future.delayed(const Duration(seconds: 1)); // Simule un chargement

    // Données simulées
    final double presents = 21;
    final double absents = 5;
    final double retards = 4;
    final total = presents + absents + retards;

    final chartData = [
      ChartData('Présents', presents, const Color(0xFF4CAF50)),
      ChartData('Absents', absents, const Color(0xFFFFA500)),
      ChartData('Retards', retards, const Color(0xFFFFEB3B)),
    ];

    emit(state.copyWith(
      isLoading: false,
      chartData: chartData,
      totalDays: total,
    ));
  }
}
