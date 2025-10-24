// lib/presentation/conges/resume_conge.dart
import 'package:flutter/material.dart';
import 'package:yatastaff/models/demande_conge_requeest.dart';
import 'dart:async';

/// 📋 Fenêtre de résumé des informations de la demande.
/// Contient trois boutons : Éditer, Annuler, Valider.
class ResumDemandeDialog extends StatefulWidget {
  final String type;
  final String periode;
  final String duree;
  final String motif;

  const ResumDemandeDialog({
    Key? key,
    required this.type,
    required this.periode,
    required this.duree,
    required this.motif,
  }) : super(key: key);

  @override
  State<ResumDemandeDialog> createState() => _ResumDemandeDialogState();
}

class _ResumDemandeDialogState extends State<ResumDemandeDialog>
    with SingleTickerProviderStateMixin {
  bool _isLoading = false;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Animation du bas vers le centre
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: SlideTransition(
        position: _slideAnimation,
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
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Résumé de la demande',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                _buildInfoRow('Type', widget.type),
                const SizedBox(height: 12),
                _buildInfoRow('Période', widget.periode),
                const SizedBox(height: 12),
                _buildInfoRow('Durée', widget.duree),
                const SizedBox(height: 12),
                _buildInfoRow('Motif', widget.motif),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildActionButton(Icons.edit, Colors.blue, _handleEdit),
                    const SizedBox(width: 12),
                    _buildActionButton(Icons.refresh, Colors.red, _handleCancel),
                    const SizedBox(width: 12),
                    _buildValidateButton(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label :', style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(value, style: const TextStyle(color: Colors.black54)),
        const Divider(),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, Color color, VoidCallback onPressed) {
    return Container(
      width: 50,
      height: 50,
      decoration:
      BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: IconButton(icon: Icon(icon, color: Colors.white), onPressed: onPressed),
    );
  }

  Widget _buildValidateButton() {
    return Container(
      width: 50,
      height: 50,
      decoration:
      BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(12)),
      child: IconButton(
        icon: _isLoading
            ? const CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
            : const Icon(Icons.check, color: Colors.white),
        onPressed: _isLoading ? null : _handleValidate,
      ),
    );
  }

  void _handleEdit() {
    Navigator.pop(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => CongeRequestDialog(
        initialType: widget.type,
        initialDateDebut: widget.periode.split(' → ').first,
        initialDateFin: widget.periode.split(' → ').last,
        initialMotif: widget.motif,
      ),
    );
  }

  void _handleCancel() {
    Navigator.pop(context);
  }

  /// ✅ Validation → affiche pop-up designé de succès
  Future<void> _handleValidate() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.pop(context);

      // ✅ Affiche ton joli message de succès animé
      showDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.transparent,
        builder: (context) => const Center(
          child: AnimatedSuccessMessage(),
        ),
      );
    }
  }
}

/// ✅ Widget designé du message de succès animé + auto-fermeture
class AnimatedSuccessMessage extends StatefulWidget {
  const AnimatedSuccessMessage({Key? key}) : super(key: key);

  @override
  State<AnimatedSuccessMessage> createState() => _AnimatedSuccessMessageState();
}

class _AnimatedSuccessMessageState extends State<AnimatedSuccessMessage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _animation =
        Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
        );

    _controller.forward();

    // ⏱️ Fermeture automatique après 4 secondes
    Timer(const Duration(seconds: 4), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: const SuccessMessage(),
    );
  }
}

/// ✅ Widget statique de design (inchangé)
class SuccessMessage extends StatelessWidget {
  const SuccessMessage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      margin: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF66BB6A),
                width: 3,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.check,
                color: Color(0xFF66BB6A),
                size: 32,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Demande validée avec succès',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
