import 'package:flutter/material.dart';
import '../database/database_manager.dart';
import '../modele/redacteur.dart'; // Ton modèle Redacteur

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final _dbManager = DatabaseManager();
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();

  List<Redacteur> redacteurs = [];

  @override
  void initState() {
    super.initState();
    _dbManager.initialisation().then((_) => _chargerRedacteurs());
  }

  void _chargerRedacteurs() async {
    final data = await _dbManager.getAllRedacteurs();
    setState(() {
      redacteurs = data;
    });
  }

  void _ajouterRedacteur() async {
    if (_nomController.text.isEmpty || _prenomController.text.isEmpty || _emailController.text.isEmpty) return;

    final r = Redacteur(
      nom: _nomController.text,
      prenom: _prenomController.text,
      email: _emailController.text,
    );

    await _dbManager.insertRedacteur(r);
    _chargerRedacteurs();
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();
  }

  void _modifierRedacteur(Redacteur r) {
    _nomController.text = r.nom;
    _prenomController.text = r.prenom;
    _emailController.text = r.email;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Modifier Rédacteur'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nomController, decoration: const InputDecoration(labelText: 'Nom')),
            TextField(controller: _prenomController, decoration: const InputDecoration(labelText: 'Prénom')),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () async {
              final updated = Redacteur(
                id: r.id,
                nom: _nomController.text,
                prenom: _prenomController.text,
                email: _emailController.text,
              );
              await _dbManager.updateRedacteur(updated);
              _chargerRedacteurs();
              _nomController.clear();
              _prenomController.clear();
              _emailController.clear();
              Navigator.pop(context);
            },
            child: const Text('Modifier'),
          ),
        ],
      ),
    );
  }

  void _supprimerRedacteur(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer Rédacteur'),
        content: const Text('Voulez-vous vraiment supprimer ce rédacteur ?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
          TextButton(
            onPressed: () async {
              await _dbManager.deleteRedacteur(id);
              _chargerRedacteurs();
              Navigator.pop(context);
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestion des Rédacteurs')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _nomController, decoration: const InputDecoration(labelText: 'Nom')),
            TextField(controller: _prenomController, decoration: const InputDecoration(labelText: 'Prénom')),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _ajouterRedacteur, child: const Text('Ajouter')),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: redacteurs.length,
                itemBuilder: (context, index) {
                  final r = redacteurs[index];
                  return ListTile(
                    title: Text('${r.nom} ${r.prenom}'),
                    subtitle: Text(r.email),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.edit), onPressed: () => _modifierRedacteur(r)),
                        IconButton(icon: const Icon(Icons.delete), onPressed: () => _supprimerRedacteur(r.id!)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
