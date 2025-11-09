import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion des Rédacteurs',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      ),
      home: const PageAccueil(),
    );
  }
}

class Redacteur {
  int id;
  String nom;
  String email;

  Redacteur({required this.id, required this.nom, required this.email});
}

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  final List<Redacteur> _redacteurs = [];
  int _nextId = 1;

  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  void _ajouterRedacteur() {
    if (_nomController.text.isEmpty || _emailController.text.isEmpty) return;
    setState(() {
      _redacteurs.add(Redacteur(
        id: _nextId++,
        nom: _nomController.text,
        email: _emailController.text,
      ));
    });
    _nomController.clear();
    _emailController.clear();
    Navigator.of(context).pop();
  }

  void _modifierRedacteur(Redacteur redacteur) {
    _nomController.text = redacteur.nom;
    _emailController.text = redacteur.email;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Modifier Rédacteur'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                redacteur.nom = _nomController.text;
                redacteur.email = _emailController.text;
              });
              _nomController.clear();
              _emailController.clear();
              Navigator.of(ctx).pop();
            },
            child: const Text('Modifier'),
          ),
        ],
      ),
    );
  }

  void _supprimerRedacteur(Redacteur redacteur) {
    setState(() {
      _redacteurs.remove(redacteur);
    });
  }

  void _ouvrirDialogAjouter() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ajouter Rédacteur'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: _ajouterRedacteur,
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
        title: const Text('Gestion des Rédacteurs'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _redacteurs.length,
        itemBuilder: (ctx, index) {
          final redacteur = _redacteurs[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(redacteur.nom),
              subtitle: Text(redacteur.email),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () => _modifierRedacteur(redacteur),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _supprimerRedacteur(redacteur),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: _ouvrirDialogAjouter,
      ),
    );
  }
}
