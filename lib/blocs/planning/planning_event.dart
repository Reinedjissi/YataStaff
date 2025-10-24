import 'package:equatable/equatable.dart';


/// 🎯 Événements du BLoC Planning
abstract class PlanningEvent extends Equatable {
  const PlanningEvent();

  @override
  List<Object?> get props => [];
}

/// 🔹 Chargement des données du planning (statistiques)
class LoadPlanningEvent extends PlanningEvent {}
