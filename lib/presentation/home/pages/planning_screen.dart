import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:yatastaff/blocs/planning/planning.dart';
import 'package:yatastaff/models/chart_data.dart';

// Imports relatifs (assure-toi que les chemins correspondent bien à ton arborescence)

import 'modification_planning.dart'; // contient ModificationPlanningContent()

/// ✅ Écran principal du Planning
/// Affiche le planning, un graphique et un bouton pour ouvrir la modification dans un pop-up
class PlanningScreen extends StatelessWidget {
  const PlanningScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Le BLoC se crée ici et charge les données dès le lancement
      create: (context) => PlanningBloc()..add(LoadPlanningEvent()),
      child: BlocBuilder<PlanningBloc, PlanningState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.grey[50],

            // --- CORPS PRINCIPAL ---
            body: state.isLoading
                ? const Center(child: CircularProgressIndicator()) // Si données en cours de chargement
                : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- BARRE HAUTE : flèche retour + titre ---
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () {
                          // Retour ou redirection selon navigation
                          if (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          } else {
                            Navigator.pushReplacementNamed(context, '/home');
                          }
                        },
                      ),
                      const Text(
                        'Mon planning',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // --- SECTION : Planning hebdomadaire ---
                  _buildWeeklyScheduleCard(),

                  const SizedBox(height: 24),

                  // --- SECTION : Graphique circulaire ---
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Statistiques du mois',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Diagramme circulaire
                        SizedBox(
                          height: 280,
                          child: SfCircularChart(
                            tooltipBehavior: TooltipBehavior(
                              enable: true,
                              format: 'point.x : point.y jours (point.percentage%)',
                            ),
                            series: <CircularSeries>[
                              PieSeries<ChartData, String>(
                                dataSource: state.chartData,
                                xValueMapper: (ChartData data, _) => data.category,
                                yValueMapper: (ChartData data, _) => data.value,
                                pointColorMapper: (ChartData data, _) => data.color,
                                dataLabelSettings: const DataLabelSettings(
                                  isVisible: true,
                                  labelPosition: ChartDataLabelPosition.outside,
                                  textStyle: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  connectorLineSettings: ConnectorLineSettings(
                                    type: ConnectorType.curve,
                                    length: '10%',
                                  ),
                                ),
                                dataLabelMapper: (ChartData data, _) {
                                  final total = state.totalDays == 0 ? 1 : state.totalDays;
                                  double percentage = (data.value / total) * 100;
                                  return '${percentage.toStringAsFixed(1)}%\n${data.category}';
                                },
                                explode: true,
                                explodeIndex: 0,
                                strokeColor: Colors.white,
                                strokeWidth: 2,
                                radius: '80%',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Légendes sous le graphique
                        for (var item in state.chartData)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildLegendItem(
                              item.category,
                              item.color,
                              item.value.toInt(),
                              state.totalDays == 0
                                  ? 0.0
                                  : (item.value / state.totalDays) * 100,
                            ),
                          ),

                        const SizedBox(height: 24),

                        // Ligne du total des jours
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total de jours',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              Text(
                                '${state.totalDays.toInt()} jours',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFFA500),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // espace bas pour ne pas être masqué
                  SizedBox(
                      height: MediaQuery.of(context).viewPadding.bottom + 10),
                ],
              ),
            ),

            // --- FLOATING ACTION BUTTON ---
            floatingActionButton: FloatingActionButton(
              backgroundColor: const Color(0xFFFFA500),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              onPressed: () {
                // ✅ Ouverture du pop-up de modification dans la même page
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true, // pour scroll si clavier ouvert
                  backgroundColor: Colors.transparent, // bords arrondis visibles
                  builder: (context) {
                    return DraggableScrollableSheet(
                      expand: false,
                      initialChildSize: 0.9,
                      minChildSize: 0.6,
                      maxChildSize: 0.95,
                      builder: (context, scrollController) => Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.vertical(top: Radius.circular(25)),
                        ),
                        padding: const EdgeInsets.all(20),
                        child: SingleChildScrollView(
                          controller: scrollController,
                          child: const ModificationPlanningContent(),
                        ),
                      ),
                    );
                  },
                );
              },
              child: const Icon(Icons.add, color: Colors.white),
            ),
          );
        },
      ),
    );
  }

  /// 🔹 Widget : Légende sous le graphique
  Widget _buildLegendItem(
      String label, Color color, int value, double percentage) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
              width: 16,
              height: 16,
              decoration:
              BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500)),
          ),
          Text('$value j',
              style:
              const TextStyle(fontSize: 13, color: Colors.black54)),
          const SizedBox(width: 8),
          Text('(${percentage.toStringAsFixed(1)}%)',
              style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  /// 🔹 Widget : Planning hebdomadaire statique
  Widget _buildWeeklyScheduleCard() {
    final schedule = [
      {'day': 'Lundi', 'time': '8h00 - 17h00'},
      {'day': 'Mardi', 'time': '8h00 - 17h00'},
      {'day': 'Mercredi', 'time': '8h00 - 17h00'},
      {'day': 'Jeudi', 'time': '8h00 - 17h00'},
      {'day': 'Vendredi', 'time': '8h00 - 17h00'},
      {'day': 'Samedi', 'time': '8h00 - 17h00'},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: const [
            Icon(Icons.calendar_today, size: 20, color: Colors.black54),
            SizedBox(width: 8),
            Text('Planning hebdomadaire',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87)),
          ]),
          const SizedBox(height: 20),
          for (var item in schedule)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item['day']!,
                      style: const TextStyle(
                          fontSize: 15, color: Colors.black87)),
                  Text(item['time']!,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
