import 'package:flutter/material.dart';

/// 🟨 Classe pour stocker les données d’un jour
class DaySchedule {
  String day;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  bool isAbsent;

  DaySchedule({
    required this.day,
    this.startTime,
    this.endTime,
    this.isAbsent = false,
  });
}

/// 🟩 Widget réutilisable : contenu du formulaire de modification
class ModificationPlanningContent extends StatefulWidget {
  const ModificationPlanningContent({Key? key}) : super(key: key);

  @override
  State<ModificationPlanningContent> createState() => _ModificationPlanningContentState();
}

class _ModificationPlanningContentState extends State<ModificationPlanningContent> {
  late List<DaySchedule> _weekSchedule;

  @override
  void initState() {
    super.initState();
    // ✅ Initialisation des jours de la semaine
    _weekSchedule = [
      DaySchedule(day: 'Lundi'),
      DaySchedule(day: 'Mardi'),
      DaySchedule(day: 'Mercredi'),
      DaySchedule(day: 'Jeudi'),
      DaySchedule(day: 'Vendredi'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( // ✅ Contenu scrollable si dépassement
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 🟧 En-tête avec titre et bouton de fermeture
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Modification Planning',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.black54, size: 24),
                onPressed: () => Navigator.of(context).pop(),
                splashRadius: 20,
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 🟩 Liste des jours (formulaire dynamique)
          ...List.generate(_weekSchedule.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _buildDayRow(index),
            );
          }),

          const SizedBox(height: 20),

          // 🟦 Boutons d’action
          Row(
            children: [
              // 🔴 Annuler
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEF5350),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.refresh, size: 20),
                      SizedBox(width: 8),
                      Text('Annuler'),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // 🟢 Valider
              Expanded(
                child: ElevatedButton(
                  onPressed: _saveSchedule,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF66BB6A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check, size: 20),
                      SizedBox(width: 8),
                      Text('Valider'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔹 Construit chaque bloc de jour
  Widget _buildDayRow(int index) {
    final daySchedule = _weekSchedule[index];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            daySchedule.day,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),

          // Ligne : Début | Fin | Absent
          Row(
            children: [
              Expanded(
                child: _buildTimeButton(
                  label: 'Début',
                  time: daySchedule.startTime,
                  isEnabled: !daySchedule.isAbsent,
                  onTap: () => _selectTime(context, index, true),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildTimeButton(
                  label: 'Fin',
                  time: daySchedule.endTime,
                  isEnabled: !daySchedule.isAbsent,
                  onTap: () => _selectTime(context, index, false),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildAbsentButton(
                  isAbsent: daySchedule.isAbsent,
                  onTap: () {
                    setState(() {
                      daySchedule.isAbsent = !daySchedule.isAbsent;
                      if (daySchedule.isAbsent) {
                        daySchedule.startTime = null;
                        daySchedule.endTime = null;
                      }
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔸 Bouton d’heure
  Widget _buildTimeButton({
    required String label,
    required TimeOfDay? time,
    required bool isEnabled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: isEnabled ? onTap : null,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isEnabled ? Colors.grey[300]! : Colors.grey[200]!,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.access_time_outlined,
              size: 16,
              color: isEnabled ? Colors.grey[600] : Colors.grey[400],
            ),
            const SizedBox(width: 6),
            Text(
              time != null ? _formatTime(time) : label,
              style: TextStyle(
                fontSize: 13,
                color: isEnabled ? Colors.black87 : Colors.grey[400],
                fontWeight: time != null ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔸 Bouton Absent
  Widget _buildAbsentButton({
    required bool isAbsent,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isAbsent ? const Color(0xFFEF5350) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isAbsent ? const Color(0xFFEF5350) : Colors.grey[300]!,
          ),
        ),
        child: Center(
          child: Text(
            'Absent',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isAbsent ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  /// 🕑 Sélecteur d’heure
  Future<void> _selectTime(BuildContext context, int dayIndex, bool isStartTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFFFA500),
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStartTime) {
          _weekSchedule[dayIndex].startTime = picked;
        } else {
          _weekSchedule[dayIndex].endTime = picked;
        }
      });
    }
  }

  /// 🕐 Formate l’heure HH:mm
  String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// 💾 Validation et sauvegarde
  void _saveSchedule() {
    bool isValid = true;
    String errorMessage = '';

    for (var day in _weekSchedule) {
      if (!day.isAbsent && (day.startTime == null || day.endTime == null)) {
        isValid = false;
        errorMessage = 'Veuillez remplir tous les horaires ou marquer comme absent';
        break;
      }
    }

    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Planning modifié avec succès !'),
        backgroundColor: Color(0xFF66BB6A),
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.of(context).pop();
    _sendToAPI();
  }

  /// 🌐 Simulation d’envoi à l’API
  Future<void> _sendToAPI() async {
    final Map<String, dynamic> scheduleData = {};
    for (var day in _weekSchedule) {
      scheduleData[day.day] = {
        'absent': day.isAbsent,
        'start_time': day.startTime != null ? _formatTime(day.startTime!) : null,
        'end_time': day.endTime != null ? _formatTime(day.endTime!) : null,
      };
    }
    print('📤 Données envoyées : $scheduleData');
  }
}
