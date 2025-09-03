import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() => _instance;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'app_task.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT UNIQUE NOT NULL,
        phone TEXT UNIQUE,
        password TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        description TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id)
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE notes(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id INTEGER NOT NULL,
          title TEXT NOT NULL,
          description TEXT,
          created_at TEXT NOT NULL,
          updated_at TEXT NOT NULL,
          FOREIGN KEY (user_id) REFERENCES users (id)
        )
      ''');
    }
  }

  String _hashPassword(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<Map<String, dynamic>?> registerUser({
    required String username,
    String? phone,
    required String password,
  }) async {
    try {
      final db = await database;
      
      // Vérifier si l'utilisateur existe déjà
      final existingUser = await db.query(
        'users',
        where: 'username = ? OR phone = ?',
        whereArgs: [username, phone ?? ''],
      );

      if (existingUser.isNotEmpty) {
        return {'success': false, 'message': 'Nom d\'utilisateur ou téléphone déjà utilisé'};
      }

      // Créer le nouvel utilisateur
      final hashedPassword = _hashPassword(password);
      final userId = await db.insert('users', {
        'username': username,
        'phone': phone,
        'password': hashedPassword,
        'created_at': DateTime.now().toIso8601String(),
      });

      return {
        'success': true,
        'message': 'Inscription réussie',
        'userId': userId,
      };
    } catch (e) {
      return {'success': false, 'message': 'Erreur lors de l\'inscription: $e'};
    }
  }

  Future<Map<String, dynamic>?> loginUser({
    required String usernameOrPhone,
    required String password,
  }) async {
    try {
      final db = await database;
      final hashedPassword = _hashPassword(password);

      final result = await db.query(
        'users',
        where: '(username = ? OR phone = ?) AND password = ?',
        whereArgs: [usernameOrPhone, usernameOrPhone, hashedPassword],
      );

      if (result.isNotEmpty) {
        return {
          'success': true,
          'message': 'Connexion réussie',
          'user': result.first,
        };
      } else {
        return {'success': false, 'message': 'Nom d\'utilisateur/téléphone ou mot de passe incorrect'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Erreur lors de la connexion: $e'};
    }
  }

  Future<bool> userExists(String usernameOrPhone) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'username = ? OR phone = ?',
      whereArgs: [usernameOrPhone, usernameOrPhone],
    );
    return result.isNotEmpty;
  }

  // Méthodes CRUD pour les notes
  Future<List<Map<String, dynamic>>> getNotes(int userId) async {
    final db = await database;
    return await db.query(
      'notes',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'updated_at DESC',
    );
  }

  Future<int> insertNote({
    required int userId,
    required String title,
    String? description,
  }) async {
    final db = await database;
    final now = DateTime.now().toIso8601String();
    
    return await db.insert('notes', {
      'user_id': userId,
      'title': title,
      'description': description ?? '',
      'created_at': now,
      'updated_at': now,
    });
  }

  Future<int> updateNote({
    required int noteId,
    required String title,
    String? description,
  }) async {
    final db = await database;
    
    return await db.update(
      'notes',
      {
        'title': title,
        'description': description ?? '',
        'updated_at': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [noteId],
    );
  }

  Future<int> deleteNote(int noteId) async {
    final db = await database;
    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [noteId],
    );
  }
}
