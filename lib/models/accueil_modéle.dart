// 📁 lib/models/accueil_model.dart

import 'package:flutter/material.dart';

/// ✅ Modèle représentant les informations d’accueil d’un employé
class AccueilModel {
  final String nomEmploye; // Nom affiché dans le message de bienvenue
  final double heuresTravaillees; // Heures travaillées
  final double heuresTotales; // Total d’heures prévues
  final int joursPresence; // Jours présents cette semaine
  final int joursAbsence; // Jours d’absence cette semaine
  final List<PlanningJour> planningHebdomadaire; // Liste du planning par jour

  AccueilModel({
    required this.nomEmploye,
    required this.heuresTravaillees,
    required this.heuresTotales,
    required this.joursPresence,
    required this.joursAbsence,
    required this.planningHebdomadaire,
  });

  /// Méthode utilitaire : retourne le pourcentage d’heures travaillées
  double get tauxHeures => heuresTravaillees / heuresTotales;
}

/// ✅ Modèle représentant un jour du planning
class PlanningJour {
  final String jour;
  final String horaire;

  PlanningJour({
    required this.jour,
    required this.horaire,
  });
}
