import 'package:flutter/material.dart';
import 'login_screen.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _nom = TextEditingController();
  final _prenom = TextEditingController();
  final _email = TextEditingController();

  void _signup() {
    final nom = _nom.text.trim();
    final prenom = _prenom.text.trim();
    final email = _email.text.trim();

    if (nom.isEmpty || prenom.isEmpty || email.isEmpty) {
      _error('Veuillez remplir tous les champs.');
      return;
    }
    if (!email.contains('@')) {
      _error('Veuillez entrer un email valide.');
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Inscription réussie 🎉'),
        content: Text('Bienvenue, $prenom $nom !'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => const LoginScreen()));
            },
            child: const Text('Retour à la connexion'),
          )
        ],
      ),
    );
  }

  void _error(String msg) => showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Erreur'),
          content: Text(msg),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Inscription')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const Text('Créer un compte',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 30),
            TextField(controller: _nom, decoration: const InputDecoration(labelText: 'Nom')),
            const SizedBox(height: 15),
            TextField(controller: _prenom, decoration: const InputDecoration(labelText: 'Prénom')),
            const SizedBox(height: 15),
            TextField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
                onPressed: _signup,
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                child: const Text("S'inscrire", style: TextStyle(fontSize: 18)))
          ]),
        ),
      );
}