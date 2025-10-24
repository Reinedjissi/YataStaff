import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:yatastaff/blocs/presence/presence_bloc.dart';
import 'package:yatastaff/blocs/presence/presence_event.dart';
import 'package:yatastaff/blocs/presence/presence_state.dart';
import 'package:yatastaff/models/pr%C3%A9sence_model.dart';

class PresenceScreen extends StatefulWidget {
  const PresenceScreen({Key? key}) : super(key: key);

  @override
  State<PresenceScreen> createState() => _PresenceScreenState();
}

class _PresenceScreenState extends State<PresenceScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // Simulations locales des statuts journaliers
  final Map<DateTime, PresenceType> _presenceIndicators = {
    DateTime(2025, 10, 1): PresenceType.present,
    DateTime(2025, 10, 2): PresenceType.justified,
    DateTime(2025, 10, 4): PresenceType.present,
    DateTime(2025, 10, 6): PresenceType.justified,
    DateTime(2025, 10, 9): PresenceType.absent,
    DateTime(2025, 10, 11): PresenceType.justifiedAbsence,
    DateTime(2025, 10, 14): PresenceType.late,
    DateTime(2025, 10, 15): PresenceType.present,
  };

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocListener<PresenceBloc, PresenceState>(
      listener: (context, state) {
        if (state is PresenceLoaded) {
          _showDayDetailsDialog(context, state.detail);
        } else if (state is PresenceNoData) {
          _showNoDataDialog(context, state.selectedDay);
        }
      },
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- EN-TÊTE
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        } else {
                          Navigator.pushReplacementNamed(context, '/home');
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Historique de présence',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              // --- STATISTIQUES
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.5,
                  children: [
                    _buildStatCard(
                      title: 'Présence semaine',
                      value: '72h',
                      icon: Icons.person_outline,
                      iconColor: const Color(0xFFFFA500),
                      iconBgColor: const Color(0xFFFFF3E0),
                    ),
                    _buildStatCard(
                      title: 'Retard semaine',
                      value: '5h',
                      icon: Icons.warning_amber_outlined,
                      iconColor: Colors.red,
                      iconBgColor: const Color(0xFFFFEBEE),
                    ),
                    _buildStatCard(
                      title: 'Heures Supp',
                      value: '10h',
                      icon: Icons.access_time_outlined,
                      iconColor: Colors.blue,
                      iconBgColor: const Color(0xFFE3F2FD),
                    ),
                    _buildStatCard(
                      title: 'Status',
                      value: 'Actif',
                      icon: Icons.check_circle_outline,
                      iconColor: Colors.green,
                      iconBgColor: const Color(0xFFE8F5E9),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // --- CALENDRIER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.calendar_today,
                              size: 20, color: Colors.black54),
                          SizedBox(width: 8),
                          Text(
                            'Calendrier de présences',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Calendrier
                      TableCalendar(
                        firstDay: DateTime.utc(2020, 1, 1),
                        lastDay: DateTime.utc(2030, 12, 31),
                        focusedDay: _focusedDay,
                        selectedDayPredicate: (day) =>
                            isSameDay(_selectedDay, day),
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });

                          context
                              .read<PresenceBloc>()
                              .add(SelectDayEvent(selectedDay));
                        },
                        calendarFormat: CalendarFormat.month,
                        startingDayOfWeek: StartingDayOfWeek.monday,
                        headerStyle: const HeaderStyle(
                            formatButtonVisible: false, titleCentered: false),
                        calendarBuilders: CalendarBuilders(
                          defaultBuilder: (context, day, _) =>
                              _buildDayCell(day),
                          selectedBuilder: (context, day, _) =>
                              _buildDayCell(day, isSelected: true),
                          todayBuilder: (context, day, _) =>
                              _buildDayCell(day, isToday: true),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // --- LÉGENDE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Légende',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildLegendItem('Présent', Colors.green),
                    const SizedBox(height: 8),
                    _buildLegendItem('Retard justifié', const Color(0xFFFFA500)),
                    const SizedBox(height: 8),
                    _buildLegendItem('Retard', Colors.orange),
                    const SizedBox(height: 8),
                    _buildLegendItem('Absence justifiée', Colors.purple),
                    const SizedBox(height: 8),
                    _buildLegendItem('Absent', Colors.red),
                  ],
                ),
              ),

              SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
            ],
          ),
        ),
      ),
    );
  }

  // --- Dialogs ---
  void _showNoDataDialog(BuildContext context, DateTime date) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Aucune donnée'),
        content: Text(
            'Aucune information disponible pour le ${date.day}/${date.month}/${date.year}.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer')),
        ],
      ),
    );
  }

  void _showDayDetailsDialog(BuildContext context, PresenceDayDetail detail) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(
            'Détails du ${detail.date.day}/${detail.date.month}/${detail.date.year}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Statut : ${_presenceTypeToLabel(detail.type)}'),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Heure arrivée'),
                Text(detail.heureArrivee),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Heure départ'),
                Text(detail.heureDepart),
              ],
            ),
            if (detail.motif != null) ...[
              const SizedBox(height: 8),
              const Text('Motif :',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              Text(detail.motif!),
            ],
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer')),
        ],
      ),
    );
  }

  // --- Widgets utilitaires ---
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54)),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value,
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: value == 'Actif' ? Colors.green : iconColor)),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: iconColor, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayCell(DateTime day,
      {bool isSelected = false, bool isToday = false}) {
    final normalized = DateTime(day.year, day.month, day.day);
    final presenceType = _presenceIndicators[normalized];

    Color? indicatorColor;
    switch (presenceType) {
      case PresenceType.present:
        indicatorColor = Colors.green;
        break;
      case PresenceType.justified:
        indicatorColor = const Color(0xFFFFA500);
        break;
      case PresenceType.late:
        indicatorColor = Colors.orange;
        break;
      case PresenceType.justifiedAbsence:
        indicatorColor = Colors.purple;
        break;
      case PresenceType.absent:
        indicatorColor = Colors.red;
        break;
      default:
        indicatorColor = null;
    }

    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFFFFA500).withOpacity(0.2)
            : isToday
            ? Colors.blue.withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: isSelected
            ? Border.all(color: const Color(0xFFFFA500), width: 2)
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('${day.day}',
              style: TextStyle(
                  fontSize: 14,
                  color: day.month != _focusedDay.month
                      ? Colors.grey.withOpacity(0.4)
                      : Colors.black87)),
          const SizedBox(height: 4),
          if (indicatorColor != null)
            Container(
              width: 30,
              height: 4,
              decoration: BoxDecoration(
                  color: indicatorColor,
                  borderRadius: BorderRadius.circular(2)),
            ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
            width: 16, height: 16, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 12),
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.black87)),
      ],
    );
  }

  String _presenceTypeToLabel(PresenceType t) {
    switch (t) {
      case PresenceType.present:
        return 'Présent';
      case PresenceType.justified:
        return 'Retard justifié / Justifié';
      case PresenceType.late:
        return 'Retard';
      case PresenceType.justifiedAbsence:
        return 'Absence justifiée';
      case PresenceType.absent:
        return 'Absent';
    }
  }
}
