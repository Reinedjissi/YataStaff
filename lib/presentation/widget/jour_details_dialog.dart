// lib/presentation/conges/widgets/jour_details_dialog.dart
import 'package:flutter/material.dart';
import 'package:yatastaff/models/pr%C3%A9sence_model.dart';

/// Boîte de dialogue affichant les détails d’un jour de présence.
/// Utilise le modèle PresenceDayDetail défini dans presence_model.dart
class JourDetailsDialog extends StatelessWidget {
  // Remarque : on utilise PresenceDayDetail (nom du modèle fourni précédemment).
  final PresenceDayDetail jour;

  const JourDetailsDialog({Key? key, required this.jour}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Titre : date
            Text(
              "Détails du ${jour.date.day}/${jour.date.month}/${jour.date.year}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),
            const Divider(height: 20),

            // Statut (converti en libellé lisible)
            _buildDetail("Statut", _presenceTypeToLabel(jour.type)),

            // Heures (affiche seulement si présentes)
            if (jour.heureArrivee.isNotEmpty) _buildDetail("Heure d’arrivée", jour.heureArrivee),
            if (jour.heureDepart.isNotEmpty) _buildDetail("Heure de départ", jour.heureDepart),

            // Motif / justification (nullable)
            if (jour.motif != null && jour.motif!.isNotEmpty)
              _buildDetail("Justification", jour.motif!),

            const SizedBox(height: 16),

            // Bouton fermer
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text("Fermer"),
            ),
          ],
        ),
      ),
    );
  }

  /// Ligne d'information (label + valeur)
  Widget _buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  /// Convertit PresenceType en label lisible à afficher
  String _presenceTypeToLabel(PresenceType t) {
    switch (t) {
      case PresenceType.present:
        return 'Présent';
      case PresenceType.justified:
        return 'Retard justifié';
      case PresenceType.late:
        return 'Retard';
      case PresenceType.justifiedAbsence:
        return 'Absence justifiée';
      case PresenceType.absent:
        return 'Absent';
    }
  }
}
