import 'dart:convert';
import 'package:http/http.dart' as http;

class KonversiWaktu {
  // Mengambil waktu untuk timezone tertentu (contoh: 'Asia/Jakarta' atau 'Asia/Tokyo')
  static Future<String?> ambilWaktu(String zona) async {
    try {
      final res = await http.get(Uri.parse('https://worldtimeapi.org/api/timezone/\$zona'));
      if (res.statusCode == 200) {
        final d = jsonDecode(res.body);
        return d['datetime'] as String?;
      }
    } catch (e) {
      // ignore
    }
    return null;
  }
}
