import 'package:flutter/material.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des Contacts',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const ContactHomePage(),
    );
  }
}

class Contact {
  String nom;
  String numero;

  Contact({required this.nom, required this.numero});
}

class ContactHomePage extends StatefulWidget {
  const ContactHomePage({super.key});

  @override
  State<ContactHomePage> createState() => _ContactHomePageState();
}

class _ContactHomePageState extends State<ContactHomePage> {
  final List<Contact> _contacts = [];
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _numeroController = TextEditingController();

  void _ajouterContact() {
    if (_nomController.text.isNotEmpty && _numeroController.text.isNotEmpty) {
      setState(() {
        _contacts.add(Contact(
          nom: _nomController.text,
          numero: _numeroController.text,
        ));
      });
      _nomController.clear();
      _numeroController.clear();
      Navigator.pop(context);
    }
  }

  void _modifierContact(int index) {
    _nomController.text = _contacts[index].nom;
    _numeroController.text = _contacts[index].numero;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Modifier contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _numeroController,
              decoration: const InputDecoration(labelText: 'Numéro'),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _contacts[index].nom = _nomController.text;
                _contacts[index].numero = _numeroController.text;
              });
              _nomController.clear();
              _numeroController.clear();
              Navigator.pop(context);
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  void _supprimerContact(int index) {
    setState(() {
      _contacts.removeAt(index);
    });
  }

  void _ouvrirFormulaireAjout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nouveau contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _numeroController,
              decoration: const InputDecoration(labelText: 'Numéro'),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: _ajouterContact,
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion des Contacts'),
        centerTitle: true,
      ),
      body: _contacts.isEmpty
          ? const Center(child: Text('Aucun contact ajouté.'))
          : ListView.builder(
              itemCount: _contacts.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(_contacts[index].nom),
                    subtitle: Text(_contacts[index].numero),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.teal),
                          onPressed: () => _modifierContact(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _supprimerContact(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _ouvrirFormulaireAjout,
        child: const Icon(Icons.add),
      ),
    );
  }
}
