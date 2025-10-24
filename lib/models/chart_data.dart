import 'package:flutter/material.dart';

/// 📈 Modèle de donnée pour un segment du graphique
class ChartData {
  final String category;
  final double value;
  final Color color;

  ChartData(this.category, this.value, this.color);
}
