// demande_conge.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'resume_demande.dart'; // <--- Assure-toi que ce fichier existe

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demande de Congé',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr', 'FR'),
        Locale('en', 'US'),
      ],
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  void _openCongeDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.transparent, // ✅ 100 % transparent maintenant
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, __, ___) => const SizedBox.shrink(),
      transitionBuilder: (context, anim1, anim2, child) {
        final curved = Curves.easeOutBack.transform(anim1.value);
        return Transform.scale(
          scale: curved,
          child: Opacity(
            opacity: anim1.value,
            child: const Center(child: CongeRequestDialog()),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: 'unique_fab_conge',
        onPressed: () => _openCongeDialog(context),
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text('Gestion des Congés'),
      ),
      body: const Center(
        child: Text(
          'Cliquez sur le bouton pour faire une demande de congé',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class CongeRequestDialog extends StatefulWidget {
  const CongeRequestDialog({Key? key}) : super(key: key);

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
    return Material(
      color: Colors.transparent, // ✅ Pas de fond blanc qui cache la page
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Demande de congé',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                const Text('Type de congé', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCongeType,
                      isExpanded: true,
                      hint: const Text('Sélectionner un type'),
                      items: _congeTypes
                          .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                          .toList(),
                      onChanged: (value) => setState(() => _selectedCongeType = value),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                const Text('Date de début', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                _buildDateField(
                  controller: _dateDebutController,
                  hintText: 'Choisir une date',
                  onTap: () => _selectDate(context, true),
                ),
                const SizedBox(height: 16),

                const Text('Date de fin', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                _buildDateField(
                  controller: _dateFinController,
                  hintText: 'Choisir une date',
                  onTap: () => _selectDate(context, false),
                ),
                const SizedBox(height: 16),

                const Text('Motif', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(
                  controller: _motifController,
                  maxLines: 5,
                  maxLength: _maxMotifLength,
                  decoration: const InputDecoration(
                    hintText: 'Exemple : Palu et mal de ventre',
                    filled: true,
                    fillColor: Color(0xFFF5F5F5),
                    border: OutlineInputBorder(),
                    counterText: '',
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '$_motifLength/$_maxMotifLength caractères',
                    style: TextStyle(
                      fontSize: 11,
                      color: _motifLength >= _maxMotifLength
                          ? Colors.red
                          : Colors.black45,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: _validateAndSubmit,
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: const Text('Suivant'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF22D929), // 🟧 Couleur demandée
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 28, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String hintText,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today_outlined,
                size: 18, color: Colors.grey),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                controller.text.isEmpty ? hintText : controller.text,
                style: TextStyle(
                  color: controller.text.isEmpty
                      ? Colors.black38
                      : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime now = DateTime.now();
    final DateTime initial = (isStartDate ? _dateDebut : _dateFin) ?? now;
    final DateTime? picked = await showDatePicker(
      context: context,
      locale: const Locale('fr', 'FR'),
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF66BB6A),
            onPrimary: Colors.white,
          ),
        ),
        child: child!,
      ),
    );

    if (picked != null) {
      setState(() {
        final formattedDate = DateFormat('dd/MM/yyyy').format(picked);
        if (isStartDate) {
          _dateDebut = picked;
          _dateDebutController.text = formattedDate;
        } else {
          _dateFin = picked;
          _dateFinController.text = formattedDate;
        }
      });
    }
  }

  void _validateAndSubmit() {
    if (_selectedCongeType == null) {
      _showError('Veuillez sélectionner un type de congé');
      return;
    }
    if (_dateDebut == null || _dateFin == null) {
      _showError('Veuillez sélectionner les deux dates');
      return;
    }
    if (_dateFin!.isBefore(_dateDebut!)) {
      _showError('La date de fin doit être après la date de début');
      return;
    }
    if (_motifController.text.trim().isEmpty) {
      _showError('Veuillez saisir un motif');
      return;
    }

    final duree = _dateFin!.difference(_dateDebut!).inDays + 1;

    final navigator = Navigator.of(context);
    navigator.pop();

    Future.delayed(const Duration(milliseconds: 200), () {
      showGeneralDialog(
        context: navigator.context,
        barrierDismissible: true,
        barrierLabel: '',
        barrierColor: Colors.transparent, // ✅ Fond totalement transparent
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => const SizedBox.shrink(),
        transitionBuilder: (context, anim1, anim2, child) {
          final t = Curves.easeOutBack.transform(anim1.value);
          return Transform.scale(
            scale: t,
            child: Opacity(
              opacity: anim1.value,
              child: Center(
                child: ResumDemandeDialog(
                  type: _selectedCongeType!,
                  periode:
                  'Du ${DateFormat('dd/MM/yyyy').format(_dateDebut!)} au ${DateFormat('dd/MM/yyyy').format(_dateFin!)}',
                  duree: '$duree jours',
                  motif: _motifController.text.trim(),
                ),
              ),
            ),
          );
        },
      );
    });
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }
}
