import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:yatastaff/models/conge_request.dart';
import 'package:yatastaff/presentation/home/pages/demande_conge.dart';


// Définition de l'enum CongeStatus (si ce n'est pas dans conge_request.dart)
//enum CongeStatus { approved, pending, rejected }

class CongesContent extends StatefulWidget {
  const CongesContent({Key? key}) : super(key: key);

  @override
  State<CongesContent> createState() => _CongesContentState();
}

class _CongesContentState extends State<CongesContent> {
  // --- Variables d'état ---
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // --- Données statiques (remplacez par des données dynamiques si nécessaire) ---
  final int _congesAnnuel = 5;
  final int _totalCongesAnnuel = 10;
  final int _congesExtra = 3;

  // Liste des demandes de congés
  final List<CongeRequest> _congeRequests = [
    CongeRequest(
      name: 'Noubissi Alcime',
      type: 'Congé maladie',
      period: 'Du 24/09/2025 au 30/09/2025',
      duration: '5 jours',
      reason: 'Mal de tête',
      status: CongeStatus.approved,
    ),
    CongeRequest(
      name: 'Noubissi Alcime',
      type: 'Congé familial',
      period: 'Du 25/09/2025 au 30/09/2025',
      duration: '5 jours',
      reason: 'Vacances familiales',
      status: CongeStatus.rejected,
    ),
    CongeRequest(
      name: 'Noubissi Alcime',
      type: 'Congé exceptionnel',
      period: 'Du 25/06/2025 au 30/08/2025',
      duration: '5 jours',
      reason: 'Voyage personnel',
      status: CongeStatus.pending,
    ),
  ];

  // Données du calendrier
  final Map<DateTime, CongeStatus> _congesData = {
    DateTime(2025, 10, 1): CongeStatus.approved,
    DateTime(2025, 10, 2): CongeStatus.pending,
    DateTime(2025, 10, 6): CongeStatus.rejected,
    DateTime(2025, 10, 9): CongeStatus.pending,
    DateTime(2025, 10, 15): CongeStatus.approved,
    DateTime(2025, 10, 22): CongeStatus.approved,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- En-tête de la page ---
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
                  'Gestion des congés',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // --- Cartes de solde ---
            Row(
              children: [
                Expanded(
                  child: _buildCongeCard(
                    title: 'Congés annuels',
                    value: '$_congesAnnuel/$_totalCongesAnnuel',
                    icon: Icons.event_available,
                    iconColor: Colors.green,
                    iconBgColor: Colors.green.withOpacity(0.1),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildCongeCard(
                    title: 'Congés extra',
                    value: '$_congesExtra',
                    icon: Icons.event_note,
                    iconColor: Colors.red,
                    iconBgColor: Colors.red.withOpacity(0.1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // --- Titre de la section des demandes ---
            const Text(
              'Mes demandes récentes',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // --- Liste des demandes ---
            // Utilisation de Column.children avec un map pour générer les widgets
            ..._congeRequests.map((request) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _buildCongeRequestCard(request),
            )),

            const SizedBox(height: 24),

            // --- Section calendrier ---
            _buildCalendarSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFA500),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const CongeRequestDialog(),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

    );
  }

  // --- Widgets de construction (Builders) ---

  Widget _buildCongeCard({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, color: Colors.black54)),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: iconColor),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: iconBgColor, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: iconColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCongeRequestCard(CongeRequest request) {
    Color color;
    String label;

    switch (request.status) {
      case CongeStatus.approved:
        color = Colors.green;
        label = 'Approuvée';
        break;
      case CongeStatus.pending:
        color = Colors.orange;
        label = 'En attente';
        break;
      case CongeStatus.rejected:
        color = Colors.red;
        label = 'Rejetée';
        break;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(request.name, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                child: Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text('Type : ${request.type}'),
          Text('Période : ${request.period}'),
          Text('Durée : ${request.duration}'),
          Text('Motif : ${request.reason}'),
        ],
      ),
    );
  }

  Widget _buildCalendarSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(),
      child: Column(
        children: [
          TableCalendar(
            locale: 'fr_FR', // Pour afficher le calendrier en français
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (d) => isSameDay(_selectedDay, d),
            onDaySelected: (selected, focused) {
              setState(() {
                _selectedDay = selected;
                _focusedDay = focused;
              });
            },
            calendarBuilders: CalendarBuilders(
              // Utilisation de markerBuilder pour ajouter un point sous la date
              markerBuilder: (context, day, events) {
                final status = _congesData[DateTime(day.year, day.month, day.day)];
                if (status != null) {
                  Color color;
                  switch (status) {
                    case CongeStatus.approved:
                      color = Colors.green;
                      break;
                    case CongeStatus.pending:
                      color = Colors.orange;
                      break;
                    case CongeStatus.rejected:
                      color = Colors.red;
                      break;
                  }
                  return Positioned(
                    bottom: 1,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                    ),
                  );
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildLegend('Validé', Colors.green),
              _buildLegend('En attente', Colors.orange),
              _buildLegend('Rejeté', Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(String text, Color color) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  BoxDecoration _boxDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2)),
    ],
  );
}