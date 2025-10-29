import 'package:shared_preferences/shared_preferences.dart';
import 'auth_local.dart';

class Auth {
  static const String _sessionKey = 'currentUserEmail';

  // Fungsi untuk login
  static Future<Map<String, dynamic>?> masuk(String email, String password) async {
    // 1. Dapatkan user dari database lokal
    final user = await AuthLokal.getUserByEmail(email);

    if (user == null) {
      // User tidak ditemukan
      return null;
    }

    // 2. Verifikasi password
    String hashedPassword = AuthLokal.hashPassword(password);
    if (user['password'] == hashedPassword) {
      // 3. Jika password cocok, simpan sesi
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_sessionKey, email); // Simpan email user yg login
      return user;
    }

    // Password salah
    return null;
  }

  // Fungsi untuk logout
  static Future<void> keluar() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey); // Hapus data sesi
  }

  // Fungsi untuk mengecek apakah ada user yang sedang login (untuk session)
  static Future<Map<String, dynamic>?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_sessionKey);

    if (email == null) {
      // Tidak ada sesi
      return null;
    }

    // Ambil data user lengkap dari database berdasarkan email yang tersimpan di sesi
    return await AuthLokal.getUserByEmail(email);
  }
}