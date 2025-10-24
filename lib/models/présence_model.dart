// lib/models/presence_model.dart
enum PresenceType { present, justified, late, justifiedAbsence, absent }

class PresenceDayDetail {
  final DateTime date;
  final PresenceType type;
  final String heureArrivee; // exemple '08:00' ou '' si absent
  final String heureDepart;  // exemple '16:30' ou '' si non enregistré
  final String? motif;       // nullable

  PresenceDayDetail({
    required this.date,
    required this.type,
    required this.heureArrivee,
    required this.heureDepart,
    this.motif,
  });
}
