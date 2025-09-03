import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user.dart';
import '../models/note.dart';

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
      final user = User(
        username: username,
        phone: phone,
        password: _hashPassword(password),
        createdAt: DateTime.now(),
      );

      final userId = await db.insert('users', user.toMap());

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
        final user = User.fromMap(result.first);
        return {
          'success': true,
          'message': 'Connexion réussie',
          'user': user.toMap(),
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

  Future<User?> getUserById(int userId) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );
    
    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }
    return null;
  }

  // Méthodes CRUD pour les notes avec modèles
  Future<List<Note>> getNotes(int userId) async {
    final db = await database;
    final result = await db.query(
      'notes',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'updated_at DESC',
    );
    
    return result.map((map) => Note.fromMap(map)).toList();
  }

  Future<List<Map<String, dynamic>>> getNotesAsMap(int userId) async {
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
    final now = DateTime.now();
    
    final note = Note(
      userId: userId,
      title: title,
      description: description ?? '',
      createdAt: now,
      updatedAt: now,
    );

    return await db.insert('notes', note.toMap());
  }

  Future<int> updateNote({
    required int noteId,
    required String title,
    String? description,
  }) async {
    final db = await database;
    
    // Récupérer la note existante pour garder la date de création
    final existingResult = await db.query(
      'notes',
      where: 'id = ?',
      whereArgs: [noteId],
    );
    
    if (existingResult.isEmpty) {
      throw Exception('Note non trouvée');
    }
    
    final existingNote = Note.fromMap(existingResult.first);
    final updatedNote = existingNote.copyWith(
      title: title,
      description: description ?? '',
      updatedAt: DateTime.now(),
    );

    return await db.update(
      'notes',
      updatedNote.toMap(),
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

  Future<Note?> getNoteById(int noteId) async {
    final db = await database;
    final result = await db.query(
      'notes',
      where: 'id = ?',
      whereArgs: [noteId],
    );
    
    if (result.isNotEmpty) {
      return Note.fromMap(result.first);
    }
    return null;
  }
}
