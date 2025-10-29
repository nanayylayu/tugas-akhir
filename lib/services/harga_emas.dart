import 'dart:convert';
import 'package:http/http.dart' as http;

class HargaEmas {
  // 1. Pisahkan Base URL dan Kunci API
  static const String _baseUrl = 'https://metals-api.com/api';
  
  // 2. MASUKKAN KUNCI API ANDA DI SINI
  static const String _apiKey = 'GANTI_DENGAN_KUNCI_API_ANDA'; 

  // Mengambil harga XAU per troy ounce dalam USD dari MetalsAPI, fallback mock 1900
  static Future<double> ambilPerOunceUSD() async {
    try {
      // 3. Gabungkan variabel dengan benar (tanpa '\')
      final url = Uri.parse('$_baseUrl/latest?access_key=$_apiKey&base=USD&symbols=XAU');
      
      final res = await http.get(url);
      
      if (res.statusCode == 200) {
        final d = jsonDecode(res.body);
        if (d['rates'] != null && d['rates']['XAU'] != null) {
          // Mengkonversi harga ke double dengan aman
          return (d['rates']['XAU'] as num).toDouble();
        }
      }
    } catch (e) {
      // Jika terjadi error (misal: tidak ada internet), 
      // biarkan dan kembalikan nilai fallback
    }
    
    // 4. Kembalikan nilai default jika try-catch gagal
    return 1900.0; 
  }

  // Fungsi utilitas untuk konversi
  static double ounceKeGram(double ounce) {
    const gPerOunce = 31.1035;
    return ounce / gPerOunce;
  }
}