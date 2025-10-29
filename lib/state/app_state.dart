// import 'dart:convert';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:flutter/foundation.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../models/produk.dart';
// import '../models/account.dart';

// enum MataUang { idr, usd, sgd, cny }

// enum ZonaWaktu { wib, wita, wit, london }

// class AppState extends ChangeNotifier {
//   // data
//   List<Produk> produk = [];
//   Set<int> favorit = {};
//   List<Account> accounts = [];
//   int? activeIndex;

//   // UI selections
//   MataUang currency = MataUang.idr;
//   ZonaWaktu zone = ZonaWaktu.wib;

//   // kurs (IDR base); bisa kamu update kapanpun
//   Map<MataUang, double> rate = {
//     MataUang.idr: 1.0,
//     MataUang.usd: 0.000062, // ~ IDR -> USD (contoh)
//     MataUang.sgd: 0.000083, // SGD
//     MataUang.cny: 0.00045, // CNY
//   };

//   Future<void> init() async {
//     final sp = await SharedPreferences.getInstance();

//     // load products
//     final raw = await rootBundle.loadString('assets/data/produk.json');
//     final list = (json.decode(raw) as List).map((e) {
//       // auto-fix jika JSON masih pakai "assets/"
//       if ((e['gambar'] as String).startsWith('assets/')) {
//         e['gambar'] = (e['gambar'] as String).replaceFirst('assets/', 'assets/');
//       }
//       return Produk.fromJson(e);
//     }).toList();
//     produk = list;

//     // load favorites
//     favorit = sp.getStringList('fav')?.map(int.parse).toSet() ?? {};

//     // load accounts
//     final arr = sp.getStringList('accounts') ?? [];
//     accounts = arr.map((s) => Account.fromJson(json.decode(s))).toList();
//     activeIndex = sp.getInt('activeIndex');

//     notifyListeners();
//   }

//   // session & accounts
//   Future<void> addAccount(Account acc) async {
//     accounts.add(acc);
//     final sp = await SharedPreferences.getInstance();
//     sp.setStringList(
//       'accounts',
//       accounts.map((a) => json.encode(a.toJson())).toList(),
//     );
//     notifyListeners();
//   }

//   Future<void> setActive(int idx) async {
//     activeIndex = idx;
//     final sp = await SharedPreferences.getInstance();
//     sp.setInt('activeIndex', idx);
//     notifyListeners();
//   }

//   Future<void> logout() async {
//     activeIndex = null;
//     final sp = await SharedPreferences.getInstance();
//     sp.remove('activeIndex');
//     notifyListeners();
//   }

//   // favorites
//   Future<void> toggleFavorite(int id) async {
//     if (favorit.contains(id)) {
//       favorit.remove(id);
//     } else {
//       favorit.add(id);
//     }
//     final sp = await SharedPreferences.getInstance();
//     sp.setStringList('fav', favorit.map((e) => e.toString()).toList());
//     notifyListeners();
//   }

//   // selection changes
//   void setCurrency(MataUang c) {
//     currency = c;
//     notifyListeners();
//   }

//   void setZone(ZonaWaktu z) {
//     zone = z;
//     notifyListeners();
//   }

//   // helpers
//   double convertPrice(int idr) => idr * rate[currency]!;

//   String currencyLabel(MataUang c) => switch (c) {
//     MataUang.idr => 'IDR',
//     MataUang.usd => 'USD',
//     MataUang.sgd => 'SGD',
//     MataUang.cny => 'CNY',
//   };

//   // time conversion (simple offsets; DST London tidak diperhitungkan)
//   DateTime convertNow(ZonaWaktu z) {
//     final utc = DateTime.now().toUtc();
//     final h = switch (z) {
//       ZonaWaktu.wib => 7,
//       ZonaWaktu.wita => 8,
//       ZonaWaktu.wit => 9,
//       ZonaWaktu.london => 0, // tanpa DST
//     };
//     return utc.add(Duration(hours: h));
//   }
// }

import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/produk.dart';
import '../models/account.dart';

enum MataUang { idr, usd, sgd, cny }
enum ZonaWaktu { wib, wita, wit, london }

class AppState extends ChangeNotifier {
  // data
  List<Produk> produk = [];
  Set<int> favorit = {};
  List<Account> accounts = [];
  int? activeIndex;

  // UI selections
  MataUang currency = MataUang.idr;
  ZonaWaktu zone = ZonaWaktu.wib;

  // kurs (IDR base)
  Map<MataUang, double> rate = {
    MataUang.idr: 1.0,
    MataUang.usd: 0.000062,
    MataUang.sgd: 0.000083,
    MataUang.cny: 0.00045,
  };

  // 🔹 Inisialisasi data saat startup
  Future<void> init() async {
    final sp = await SharedPreferences.getInstance();

    // ✅ Load produk dari assets (pastikan path sesuai di pubspec.yaml)
    final raw = await rootBundle.loadString('assets/produk.json');
    final list = (json.decode(raw) as List).map((e) {
      return Produk.fromJson(e);
    }).toList();
    produk = list;

    // 🔹 Load favorit dari SharedPreferences
    favorit = sp.getStringList('fav')?.map(int.parse).toSet() ?? {};

    // 🔹 Load akun tersimpan
    final arr = sp.getStringList('accounts') ?? [];
    accounts = arr.map((s) => Account.fromJson(json.decode(s))).toList();
    activeIndex = sp.getInt('activeIndex');

    notifyListeners();
  }

  // 🔹 Menyimpan produk baru (jika mau load manual)
  void setProduk(List<Produk> list) {
    produk = list;
    notifyListeners();
  }

  // =====================
  // SESSION & ACCOUNT
  // =====================
  Future<void> addAccount(Account acc) async {
    accounts.add(acc);
    final sp = await SharedPreferences.getInstance();
    sp.setStringList(
      'accounts',
      accounts.map((a) => json.encode(a.toJson())).toList(),
    );
    notifyListeners();
  }

  Future<void> setActive(int idx) async {
    activeIndex = idx;
    final sp = await SharedPreferences.getInstance();
    sp.setInt('activeIndex', idx);
    notifyListeners();
  }

  Future<void> logout() async {
    activeIndex = null;
    final sp = await SharedPreferences.getInstance();
    sp.remove('activeIndex');
    notifyListeners();
  }

  // =====================
  // FAVORITE MANAGEMENT
  // =====================
  Future<void> toggleFavorite(int id) async {
    if (favorit.contains(id)) {
      favorit.remove(id);
    } else {
      favorit.add(id);
    }
    final sp = await SharedPreferences.getInstance();
    sp.setStringList('fav', favorit.map((e) => e.toString()).toList());
    notifyListeners();
  }

  // =====================
  // UI STATE MANAGEMENT
  // =====================
  void setCurrency(MataUang c) {
    currency = c;
    notifyListeners();
  }

  void setZone(ZonaWaktu z) {
    zone = z;
    notifyListeners();
  }

  // =====================
  // HELPER FUNCTIONS
  // =====================
  double convertPrice(int idr) => idr * rate[currency]!;

  String currencyLabel(MataUang c) => switch (c) {
        MataUang.idr => 'IDR',
        MataUang.usd => 'USD',
        MataUang.sgd => 'SGD',
        MataUang.cny => 'CNY',
      };

  DateTime convertNow(ZonaWaktu z) {
    final utc = DateTime.now().toUtc();
    final h = switch (z) {
      ZonaWaktu.wib => 7,
      ZonaWaktu.wita => 8,
      ZonaWaktu.wit => 9,
      ZonaWaktu.london => 0,
    };
    return utc.add(Duration(hours: h));
  }
}
