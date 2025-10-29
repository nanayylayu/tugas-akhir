import 'dart:convert';
import 'package:http/http.dart' as http;

class KonversiUang {
  // Ambil kurs dari exchangerate.host (tidak perlu API key)
  static Future<Map<String,double>?> ambilKurs() async {
    try {
      final res = await http.get(Uri.parse('https://api.exchangerate.host/latest?base=USD&symbols=IDR,SGD,MYR,JPY'));
      if (res.statusCode == 200) {
        final d = jsonDecode(res.body);
        final rates = Map<String,double>.from((d['rates'] as Map).map((k,v) => MapEntry(k, (v as num).toDouble())));
        return rates;
      }
    } catch (e) {
      // ignore
    }
    return null;
  }
}
