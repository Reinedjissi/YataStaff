// 📁 lib/screens/accueil_screen.dart

import 'package:flutter/material.dart';
import 'package:yatastaff/models/accueil_mod%C3%A9le.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 🧠 Données simulées (viendront plus tard d'une API ou d'une base de données)
    final AccueilModel model = AccueilModel(
      nomEmploye: 'Noubissi Alcime',
      heuresTravaillees: 35.5,
      heuresTotales: 144,
      joursPresence: 4,
      joursAbsence: 2,
      planningHebdomadaire: [
        PlanningJour(jour: 'Lundi', horaire: '8h00 - 17h00'),
        PlanningJour(jour: 'Mardi', horaire: '8h00 - 17h00'),
        PlanningJour(jour: 'Mercredi', horaire: '8h00 - 17h00'),
        PlanningJour(jour: 'Jeudi', horaire: '8h00 - 17h00'),
        PlanningJour(jour: 'Vendredi', horaire: '8h00 - 17h00'),
        PlanningJour(jour: 'Samedi', horaire: '8h00 - 17h00'),
      ],
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 👋 Message de bienvenue
          Center(
            child: Text(
              'Bienvenue ${model.nomEmploye}',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // ⏰ Heure de pointage (exemple statique)
          Center(
            child: RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Pointage départ : ',
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  TextSpan(
                    text: '18h30',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 🕒 Carte : Heures travaillées
          _buildWorkHoursCard(model),
          const SizedBox(height: 16),

          // 🟢 Carte : Présence semaine (texte + icône verts)
          _buildPresenceCard(
            title: 'Présence semaine',
            value: '${model.joursPresence}j/7j',
            icon: Icons.access_time,
            iconColor: Colors.green, // ✅ vert
          ),
          const SizedBox(height: 16),

          // 🔴 Carte : Absence semaine (texte + icône rouges)
          _buildPresenceCard(
            title: 'Absence semaine',
            value: '${model.joursAbsence}j/7j',
            icon: Icons.access_time,
            iconColor: Colors.redAccent, // 🔴 rouge
          ),
          const SizedBox(height: 24),

          // 📅 Planning hebdomadaire
          _buildWeeklyScheduleCard(model.planningHebdomadaire),
        ],
      ),
    );
  }

  // ==== CARTES ====

  /// 🕒 Carte des heures travaillées
  static Widget _buildWorkHoursCard(AccueilModel model) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titre et total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Heures travaillées',
                style: TextStyle(fontSize: 15, color: Colors.black87),
              ),
              Text(
                '${model.heuresTravaillees.toStringAsFixed(1)}h/${model.heuresTotales.toInt()}h',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Barre de progression
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: model.tauxHeures,
              minHeight: 8,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation(Color(0xFFFFA500)),
            ),
          ),
        ],
      ),
    );
  }

  /// 📊 Carte de présence / absence
  static Widget _buildPresenceCard({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🧾 Titre + valeur
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                const TextStyle(fontSize: 15, color: Colors.black87),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: iconColor, // ✅ couleur dynamique (vert ou rouge)
                ),
              ),
            ],
          ),

          // ⏰ Icône à droite dans un cercle coloré
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1), // ✅ cercle teinté
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 28), // ✅ icône colorée
          ),
        ],
      ),
    );
  }

  /// 📅 Carte du planning hebdomadaire
  static Widget _buildWeeklyScheduleCard(List<PlanningJour> planning) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête
          Row(
            children: const [
              Icon(Icons.calendar_today, size: 20, color: Colors.black54),
              SizedBox(width: 8),
              Text(
                'Planning hebdomadaire',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Liste des jours
          ...planning.map(
                (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item.jour,
                      style: const TextStyle(
                          fontSize: 15, color: Colors.black87)),
                  Text(item.horaire,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🎨 Style commun des cartes
  static BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }
}
