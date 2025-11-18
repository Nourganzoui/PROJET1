import 'package:flutter/material.dart';
import 'database_helper.dart';

class Contact {
  int? id;
  String nom;
  String numero;

  Contact({this.id, required this.nom, required this.numero});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'numero': numero,
    };
  }
}

class ContactHomePage extends StatefulWidget {
  const ContactHomePage({super.key});

  @override
  _ContactHomePageState createState() => _ContactHomePageState();
}

class _ContactHomePageState extends State<ContactHomePage> {
  final DatabaseHelper dbHelper = DatabaseHelper();

  List<Contact> contacts = [];

  final _nomController = TextEditingController();
  final _numeroController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  void _loadContacts() async {
    final contactMaps = await dbHelper.getContacts();
    setState(() {
      contacts = contactMaps
          .map((map) => Contact(id: map['id'], nom: map['nom'], numero: map['numero']))
          .toList();
    });
  }

  void _addContact() async {
    if (_nomController.text.isEmpty || _numeroController.text.isEmpty) return;
    final newContact = Contact(nom: _nomController.text, numero: _numeroController.text);
    await dbHelper.insertContact(newContact.toMap());
    _nomController.clear();
    _numeroController.clear();
    _loadContacts();
  }

  void _updateContact(Contact contact) async {
    if (contact.nom.isEmpty || contact.numero.isEmpty) return;
    await dbHelper.updateContact(contact.id!, {
      'nom': contact.nom,
      'numero': contact.numero,
    });
    _loadContacts();
  }

  void _deleteContact(int id) async {
    await dbHelper.deleteContact(id);
    _loadContacts();
  }

  // Méthode pour afficher la boîte de dialogue d'ajout
  void _showAddContactDialog() {
    _nomController.clear();
    _numeroController.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ajouter un contact'),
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
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              _addContact();
              Navigator.pop(context);
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }

  // Méthode pour afficher la boîte de dialogue de modification
  void _showEditContactDialog(Contact contact) {
    _nomController.text = contact.nom;
    _numeroController.text = contact.numero;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Modifier le contact'),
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
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              contact.nom = _nomController.text;
              contact.numero = _numeroController.text;
              _updateContact(contact);
              Navigator.pop(context);
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Contacts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadContacts,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (_, index) {
          final contact = contacts[index];
          return ListTile(
            title: Text(contact.nom),
            subtitle: Text(contact.numero),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _showEditContactDialog(contact),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _deleteContact(contact.id!),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddContactDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}