// lib/presentation/conges/demande_conge_request.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:yatastaff/presentation/home/pages/resume_demande.dart';

/// 🧾 Pop-up (bottom sheet) permettant à l’utilisateur de créer ou modifier une demande de congé.
class CongeRequestDialog extends StatefulWidget {
  final String? initialType;
  final String? initialDateDebut;
  final String? initialDateFin;
  final String? initialMotif;

  const CongeRequestDialog({
    Key? key,
    this.initialType,
    this.initialDateDebut,
    this.initialDateFin,
    this.initialMotif,
  }) : super(key: key);

  @override
  State<CongeRequestDialog> createState() => _CongeRequestDialogState();
}

class _CongeRequestDialogState extends State<CongeRequestDialog> {
  final TextEditingController _motifController = TextEditingController();
  final TextEditingController _dateDebutController = TextEditingController();
  final TextEditingController _dateFinController = TextEditingController();

  String? _selectedCongeType;
  DateTime? _dateDebut;
  DateTime? _dateFin;
  int _motifLength = 0;
  final int _maxMotifLength = 100;

  final List<String> _congeTypes = [
    'Congé repos',
    'Congé maladie',
    'Congé maternité',
  ];

  @override
  void initState() {
    super.initState();

    // 🧠 Remplissage automatique si on revient de l’écran résumé pour édition
    _selectedCongeType = widget.initialType;
    _dateDebutController.text = widget.initialDateDebut ?? '';
    _dateFinController.text = widget.initialDateFin ?? '';
    _motifController.text = widget.initialMotif ?? '';
    _motifLength = _motifController.text.length;

    // écouteur pour compter les caractères du motif
    _motifController.addListener(() {
      setState(() => _motifLength = _motifController.text.length);
    });
  }

  @override
  void dispose() {
    _motifController.dispose();
    _dateDebutController.dispose();
    _dateFinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 600),
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🧭 Titre et bouton de fermeture
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Demande de congé',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              const Text('Type de congé', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCongeType,
                    isExpanded: true,
                    hint: const Text('Sélectionner un type'),
                    items: _congeTypes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                    onChanged: (v) => setState(() => _selectedCongeType = v),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              const Text('Date de début', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _buildDateField(
                controller: _dateDebutController,
                hintText: 'Choisir une date',
                onTap: () => _selectDate(true),
              ),

              const SizedBox(height: 12),
              const Text('Date de fin', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _buildDateField(
                controller: _dateFinController,
                hintText: 'Choisir une date',
                onTap: () => _selectDate(false),
              ),

              const SizedBox(height: 12),
              const Text('Motif', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
                child: TextField(
                  controller: _motifController,
                  maxLines: 4,
                  maxLength: _maxMotifLength,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Raison du congé',
                    counterText: '',
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '$_motifLength/$_maxMotifLength',
                  style: TextStyle(color: _motifLength >= _maxMotifLength ? Colors.red : Colors.grey),
                ),
              ),

              const SizedBox(height: 16),
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFA500), // 🟧 Orange personnalisé
                    foregroundColor: Colors.white, // Texte et icône en blanc
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: _onSubmit,
                  icon: const Icon(Icons.send),
                  label: const Text(
                    ' résumé',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🗓️ Widget de sélection de date
  Widget _buildDateField({
    required TextEditingController controller,
    required String hintText,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today),
            const SizedBox(width: 8),
            Text(controller.text.isEmpty ? hintText : controller.text),
          ],
        ),
      ),
    );
  }

  /// Sélecteur de date avec formatage français
  Future<void> _selectDate(bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      locale: const Locale('fr', 'FR'),
    );
    if (picked != null) {
      setState(() {
        final str = DateFormat('dd/MM/yyyy').format(picked);
        if (isStart) {
          _dateDebut = picked;
          _dateDebutController.text = str;
        } else {
          _dateFin = picked;
          _dateFinController.text = str;
        }
      });
    }
  }

  /// 📨 Soumission → ouvre la fenêtre de résumé
  void _onSubmit() {
    if (_selectedCongeType == null ||
        _dateDebutController.text.isEmpty ||
        _dateFinController.text.isEmpty ||
        _motifController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    Navigator.of(context).pop(); // Ferme le formulaire
    showDialog(
      context: context,
      builder: (_) => ResumDemandeDialog(
        type: _selectedCongeType!,
        periode: "${_dateDebutController.text} → ${_dateFinController.text}",
        duree: "Calcul automatique possible ici",
        motif: _motifController.text,
      ),
    );
  }
}
