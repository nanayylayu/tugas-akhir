import 'dart:convert'; // Diperlukan untuk utf8.encode
import 'package:crypto/crypto.dart'; // Diperlukan untuk hashing SHA-256
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AuthLokal {
  static Database? _database;
  static const String _tableName = 'users';

  // Singleton pattern untuk database
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // Inisialisasi database
  static Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'user_database.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // Fungsi untuk hashing password (WAJIB untuk keamanan)
  static String hashPassword(String password) {
    var bytes = utf8.encode(password); // Ubah password menjadi bytes
    var digest = sha256.convert(bytes); // Hash menggunakan SHA-256
    return digest.toString(); // Kembalikan sebagai string
  }

  // Fungsi untuk mendaftarkan user baru
  static Future<void> daftar(String nama, String email, String password) async {
    final db = await database;
    String hashedPassword = hashPassword(password);

    await db.insert(
      _tableName,
      {'nama': nama, 'email': email, 'password': hashedPassword},
      conflictAlgorithm: ConflictAlgorithm.ignore, // Abaikan jika email sudah ada
    );
  }

  // Fungsi internal untuk mendapatkan user berdasarkan email
  static Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await database;
    final result = await db.query(
      _tableName,
      where: 'email = ?',
      whereArgs: [email],
    );

    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }
}