import 'package:equatable/equatable.dart';
import 'package:yatastaff/models/conge_request.dart';

/// ✅ État principal du BLoC Congé
class CongeState extends Equatable {
  final bool isLoading;
  final List<CongeRequest> congeRequests;
  final DateTime? selectedDay;

  const CongeState({
    this.isLoading = false,
    this.congeRequests = const [],
    this.selectedDay,
  });

  /// Méthode pratique pour copier l’état et modifier un champ
  CongeState copyWith({
    bool? isLoading,
    List<CongeRequest>? congeRequests,
    DateTime? selectedDay,
  }) {
    return CongeState(
      isLoading: isLoading ?? this.isLoading,
      congeRequests: congeRequests ?? this.congeRequests,
      selectedDay: selectedDay ?? this.selectedDay,
    );
  }

  @override
  List<Object?> get props => [isLoading, congeRequests, selectedDay];
}
