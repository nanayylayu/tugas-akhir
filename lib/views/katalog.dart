// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import '../state/app_state.dart';
// import '../models/produk.dart';
// import 'detail_produk.dart';
// import 'dart:convert';
// import 'package:flutter/services.dart' show rootBundle;

// Future<List<Produk>> loadProduk() async {
//   final data = await rootBundle.loadString('assets/produk.json');
//   final List<dynamic> jsonResult = jsonDecode(data);
//   return jsonResult.map((json) => Produk.fromJson(json)).toList();
// }

// class Katalog extends StatefulWidget {
//   const Katalog({super.key});
//   @override
//   State<Katalog> createState() => _KatalogState();
// }

// class _KatalogState extends State<Katalog> {
//   String selectedKategori = 'Semua';
//   String cari = '';

//   @override
//   Widget build(BuildContext context) {
//     final state = context.watch<AppState>();
//     final nowConverted = state.convertNow(state.zone);
//     final timeStr = DateFormat('dd MMM yyyy • HH:mm').format(nowConverted);

//     // Filter produk berdasarkan kategori & pencarian
//     final filtered = state.produk.where((p) {
//       final cocokKategori = selectedKategori == 'Semua' ||
//           p.kategori.toLowerCase() == selectedKategori.toLowerCase();
//       final cocokCari =
//           cari.isEmpty || p.nama.toLowerCase().contains(cari.toLowerCase());
//       return cocokKategori && cocokCari;
//     }).toList();

//     return Scaffold(
//       backgroundColor: const Color(0xFFFFF8EC),
//       appBar: AppBar(
//         title: const Text(
//           'Katalog Perhiasan & Emas',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: const Color(0xFF5B0A14),
//         elevation: 3,
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           // 🔍 Search bar
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//             child: TextField(
//               onChanged: (v) => setState(() => cari = v),
//               decoration: InputDecoration(
//                 hintText: 'Cari produk perhiasan...',
//                 prefixIcon: const Icon(Icons.search, color: Color(0xFF5B0A14)),
//                 filled: true,
//                 fillColor: Colors.white,
//                 contentPadding:
//                     const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(30),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//           ),

//           // 🏷️ Filter kategori
//           SizedBox(
//             height: 46,
//             child: ListView(
//               scrollDirection: Axis.horizontal,
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               children: [
//                 for (var k in [
//                   'Semua',
//                   'Cincin',
//                   'Gelang',
//                   'Kalung',
//                   'Anting',
//                   'Emasbatang'
//                 ])
//                   Padding(
//                     padding: const EdgeInsets.only(right: 8),
//                     child: ChoiceChip(
//                       label: Text(k),
//                       selected: selectedKategori == k,
//                       selectedColor: const Color(0xFF5B0A14),
//                       backgroundColor: Colors.white,
//                       elevation: 2,
//                       labelStyle: TextStyle(
//                         color: selectedKategori == k
//                             ? Colors.white
//                             : const Color(0xFF5B0A14),
//                         fontWeight: FontWeight.w600,
//                       ),
//                       onSelected: (_) => setState(() => selectedKategori = k),
//                     ),
//                   ),
//               ],
//             ),
//           ),

//           Padding(
//             padding: const EdgeInsets.only(right: 16, top: 8),
//             child: Align(
//               alignment: Alignment.centerRight,
//               child: Text('Waktu: $timeStr',
//                   style: const TextStyle(color: Colors.black54, fontSize: 12)),
//             ),
//           ),

//           const SizedBox(height: 10),

//           // 🛍️ Grid produk
//           Expanded(
//             child: filtered.isEmpty
//                 ? const Center(
//                     child: Text(
//                       '⚠ Tidak ada produk ditemukan',
//                       style: TextStyle(color: Colors.redAccent),
//                     ),
//                   )
//                 : GridView.builder(
//                     padding: const EdgeInsets.all(12),
//                     itemCount: filtered.length,
//                     gridDelegate:
//                         const SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       childAspectRatio: 0.72,
//                       mainAxisSpacing: 14,
//                       crossAxisSpacing: 14,
//                     ),
//                     itemBuilder: (_, i) => _ItemCard(p: filtered[i]),
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ItemCard extends StatelessWidget {
//   final Produk p;
//   const _ItemCard({required this.p});

//   @override
//   Widget build(BuildContext context) {
//     final state = context.watch<AppState>();
//     final hargaConverted = state.convertPrice(p.harga);
//     final hargaStr = NumberFormat.currency(
//       locale: 'id_ID',
//       symbol: state.currency == MataUang.idr
//           ? 'Rp '
//           : '${state.currencyLabel(state.currency)} ',
//     ).format(hargaConverted);

//     final fav = state.favorit.contains(p.id);

//     return InkWell(
//       onTap: () => Navigator.push(
//           context, MaterialPageRoute(builder: (_) => DetailProduk(produk: p))),
//       borderRadius: BorderRadius.circular(16),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.08),
//                 blurRadius: 8,
//                 offset: const Offset(2, 3))
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🖼️ Gambar produk (otomatis: URL / asset)
//             Expanded(
//               child: ClipRRect(
//                 borderRadius:
//                     const BorderRadius.vertical(top: Radius.circular(16)),
//                 child: p.gambar.startsWith('https://')
//                     ? Image.network(
//                         p.gambar,
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                         loadingBuilder: (context, child, progress) {
//                           if (progress == null) return child;
//                           return const Center(
//                               child: CircularProgressIndicator(
//                                   strokeWidth: 2, color: Color(0xFF5B0A14)));
//                         },
//                         errorBuilder: (_, __, ___) => const Center(
//                           child: Icon(Icons.broken_image,
//                               size: 40, color: Colors.grey),
//                         ),
//                       )
//                     : Image.asset(
//                         p.gambar,
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                         errorBuilder: (_, __, ___) => const Center(
//                           child: Icon(Icons.image_not_supported,
//                               size: 40, color: Colors.grey),
//                         ),
//                       ),
//               ),
//             ),

//             // 🏷️ Nama & Harga
//             Padding(
//               padding: const EdgeInsets.fromLTRB(10, 8, 10, 2),
//               child: Text(
//                 p.nama,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 15,
//                     color: Color(0xFF5B0A14)),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
//               child: Row(
//                 children: [
//                   Text(
//                     hargaStr,
//                     style: const TextStyle(
//                         fontWeight: FontWeight.w600, color: Colors.black87),
//                   ),
//                   const Spacer(),
//                   IconButton(
//                     onPressed: () =>
//                         context.read<AppState>().toggleFavorite(p.id),
//                     icon: Icon(
//                       fav ? Icons.favorite : Icons.favorite_border,
//                       color: fav ? Colors.redAccent : Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../models/produk.dart';
import 'detail_produk.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

// 🔹 Fungsi untuk memuat data JSON dari assets
Future<List<Produk>> loadProduk() async {
  final data = await rootBundle.loadString('assets/produk.json');
  final List<dynamic> jsonResult = jsonDecode(data);
  return jsonResult.map((json) => Produk.fromJson(json)).toList();
}

class Katalog extends StatefulWidget {
  const Katalog({super.key});
  @override
  State<Katalog> createState() => _KatalogState();
}

class _KatalogState extends State<Katalog> {
  String selectedKategori = 'Semua';
  String cari = '';

  @override
  void initState() {
    super.initState();
    // 🔹 Memuat data produk dari assets hanya sekali saat halaman dibuka
    loadProduk().then((produkList) {
      context.read<AppState>().setProduk(produkList);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final nowConverted = state.convertNow(state.zone);
    final timeStr = DateFormat('dd MMM yyyy • HH:mm').format(nowConverted);

    // 🔹 Filter produk berdasarkan kategori & pencarian
    final filtered = state.produk.where((p) {
      final cocokKategori = selectedKategori == 'Semua' ||
          p.kategori.toLowerCase() == selectedKategori.toLowerCase();
      final cocokCari =
          cari.isEmpty || p.nama.toLowerCase().contains(cari.toLowerCase());
      return cocokKategori && cocokCari;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8EC),
      appBar: AppBar(
        title: const Text(
          'Katalog Perhiasan & Emas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF5B0A14),
        elevation: 3,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 🔍 Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => cari = v),
              decoration: InputDecoration(
                hintText: 'Cari produk perhiasan...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF5B0A14)),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 🏷️ Filter kategori
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (var k in [
                  'Semua',
                  'Cincin',
                  'Gelang',
                  'Kalung',
                  'Anting',
                  'Emasbatang'
                ])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(k),
                      selected: selectedKategori == k,
                      selectedColor: const Color(0xFF5B0A14),
                      backgroundColor: Colors.white,
                      elevation: 2,
                      labelStyle: TextStyle(
                        color: selectedKategori == k
                            ? Colors.white
                            : const Color(0xFF5B0A14),
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => selectedKategori = k),
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 16, top: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text('Waktu: $timeStr',
                  style: const TextStyle(color: Colors.black54, fontSize: 12)),
            ),
          ),

          const SizedBox(height: 10),

          // 🛍️ Grid produk
          Expanded(
            child: state.produk.isEmpty
                ? const Center(
                    child: CircularProgressIndicator(
                        color: Color(0xFF5B0A14), strokeWidth: 2),
                  )
                : filtered.isEmpty
                    ? const Center(
                        child: Text(
                          '⚠ Tidak ada produk ditemukan',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: filtered.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.72,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                        ),
                        itemBuilder: (_, i) => _ItemCard(p: filtered[i]),
                      ),
          ),
        ],
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  final Produk p;
  const _ItemCard({required this.p});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final hargaConverted = state.convertPrice(p.harga);
    final hargaStr = NumberFormat.currency(
      locale: 'id_ID',
      symbol: state.currency == MataUang.idr
          ? 'Rp '
          : '${state.currencyLabel(state.currency)} ',
    ).format(hargaConverted);

    final fav = state.favorit.contains(p.id);

    return InkWell(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => DetailProduk(produk: p))),
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(2, 3))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Gambar produk (otomatis: URL / asset)
            Expanded(
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: (p.gambar.startsWith('http://') ||
                        p.gambar.startsWith('https://'))
                    ? Image.network(
                        p.gambar,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const Center(
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Color(0xFF5B0A14)));
                        },
                        errorBuilder: (_, __, ___) => const Center(
                          child: Icon(Icons.broken_image,
                              size: 40, color: Colors.grey),
                        ),
                      )
                    : Image.asset(
                        p.gambar,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (_, __, ___) => const Center(
                          child: Icon(Icons.image_not_supported,
                              size: 40, color: Colors.grey),
                        ),
                      ),
              ),
            ),

            // 🏷️ Nama & Harga
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 2),
              child: Text(
                p.nama,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF5B0A14)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
              child: Row(
                children: [
                  Text(
                    hargaStr,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, color: Colors.black87),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () =>
                        context.read<AppState>().toggleFavorite(p.id),
                    icon: Icon(
                      fav ? Icons.favorite : Icons.favorite_border,
                      color: fav ? Colors.redAccent : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
