import 'package:shared_preferences/shared_preferences.dart';

class PenyimpananLokal {
  static Future<void> simpanList(String kunci, List<String> nilai) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setStringList(kunci, nilai);
  }

  static Future<List<String>> ambilList(String kunci) async {
    final sp = await SharedPreferences.getInstance();
    return sp.getStringList(kunci) ?? [];
  }
}
