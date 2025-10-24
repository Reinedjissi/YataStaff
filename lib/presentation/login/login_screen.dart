import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Contrôleurs pour récupérer le texte des champs
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Variable pour afficher/masquer le mot de passe
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Fond blanc
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0), // marge horizontale
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // centre vertical
          children: [
            // Logo + nom de l'app
            Column(
              children: [
                Image.asset(
                  "assets/images/yatastaff.png", // ton image cube
                  height: 50,
                ),
                const SizedBox(height: 0),

                const SizedBox(height: 10),
                const Text(
                  "Connectez-vous à votre compte",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Champ Email
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "e-mail",
                hintText: "Yata@gmail.com",
                prefixIcon: const Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Champ mot de passe
            TextField(
              controller: passwordController,
              obscureText: !isPasswordVisible, // masque le mot de passe
              decoration: InputDecoration(
                labelText: "mot de passe",
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Bouton Se connecter
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  // Navigation vers la page d'accueil
                  Navigator.pushReplacementNamed(context, "/home");
                },
                child: const Text(
                  "Se connecter",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Lien mot de passe oublié
            GestureDetector(
              onTap: () {
                // TODO: Ajouter la logique mot de passe oublié
              },
              child: const Text(
                "Mot de passe oublié ?",
                style: TextStyle(color: Colors.black54),
              ),
            )
          ],
        ),
      ),
    );
  }
}
