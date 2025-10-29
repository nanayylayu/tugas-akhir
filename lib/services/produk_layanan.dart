import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/produk.dart';

class ProdukLayanan {
  static Future<List<Produk>> muatSemua() async {
    final data = await rootBundle.loadString('assets/data/daftar_produk.json');
    final list = json.decode(data) as List;
    return list.map((e) => Produk.fromJson(e)).toList();
  }
}
