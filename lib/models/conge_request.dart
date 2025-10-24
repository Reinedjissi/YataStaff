import 'package:flutter/material.dart';

/// --------------------------------------------------------------
/// 📦 Modèle de données : CongeRequest
/// --------------------------------------------------------------
/// Représente une demande de congé avec son statut, sa période,
/// sa durée, son type et son motif.
/// --------------------------------------------------------------

/// 🔹 Statuts possibles pour une demande de congé
enum CongeStatus {
  approved, // ✅ Congé validé (vert)
  pending,  // 🟠 Congé en attente
  rejected, // 🔴 Congé rejeté
}

extension CongeStatusExtension on CongeStatus {
  /// Renvoie une couleur en fonction du statut du congé
  Color toColor() {
    switch (this) {
      case CongeStatus.approved:
        return Colors.green;
      case CongeStatus.pending:
        return Colors.orange;
      case CongeStatus.rejected:
        return Colors.redAccent;
    }
  }

  /// Renvoie un libellé lisible pour l'UI
  String get label {
    switch (this) {
      case CongeStatus.approved:
        return "Approuvé";
      case CongeStatus.pending:
        return "En attente";
      case CongeStatus.rejected:
        return "Rejeté";
    }
  }
}

/// 🔹 Classe représentant une demande de congé
class CongeRequest {
  final String name;        // Nom de l'utilisateur
  final String type;        // Type de congé (ex: maladie, vacances, etc.)
  final String period;      // Période du congé
  final String duration;    // Durée totale (ex: "5 jours")
  final String reason;      // Motif du congé
  final CongeStatus status; // Statut du congé

  const CongeRequest({
    required this.name,
    required this.type,
    required this.period,
    required this.duration,
    required this.reason,
    required this.status,
  });

  /// Copie l'objet avec de nouvelles valeurs
  CongeRequest copyWith({
    String? name,
    String? type,
    String? period,
    String? duration,
    String? reason,
    CongeStatus? status,
  }) {
    return CongeRequest(
      name: name ?? this.name,
      type: type ?? this.type,
      period: period ?? this.period,
      duration: duration ?? this.duration,
      reason: reason ?? this.reason,
      status: status ?? this.status,
    );
  }
}
