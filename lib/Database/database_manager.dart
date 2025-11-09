import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../modele/redacteur.dart';

class DatabaseManager {
  late Database _database;

  Future<void> initialisation() async {
    _database = await openDatabase(
      join(await getDatabasesPath(), 'redacteurs_database.db'),
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE redacteurs(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT,
            prenom TEXT,
            email TEXT
          )
        ''');
      },
      version: 1,
    );
  }

  Future<void> insertRedacteur(Redacteur redacteur) async {
    await _database.insert('redacteurs', redacteur.toMap());
  }

  Future<List<Redacteur>> getAllRedacteurs() async {
    final List<Map<String, dynamic>> maps = await _database.query('redacteurs');
    return List.generate(maps.length, (i) {
      return Redacteur.fromMap(maps[i]);
    });
  }

  Future<void> updateRedacteur(Redacteur redacteur) async {
    await _database.update(
      'redacteurs',
      redacteur.toMap(),
      where: 'id = ?',
      whereArgs: [redacteur.id],
    );
  }

  Future<void> deleteRedacteur(int id) async {
    await _database.delete(
      'redacteurs',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
