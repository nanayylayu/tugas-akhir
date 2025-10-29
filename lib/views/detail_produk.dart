import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/produk.dart';
import '../state/app_state.dart';

class DetailProduk extends StatelessWidget {
  final Produk produk;
  const DetailProduk({super.key, required this.produk});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<AppState>();
    final price = st.convertPrice(produk.harga);
    final priceStr = NumberFormat.currency(
      locale: 'id_ID',
      symbol: st.currency == MataUang.idr ? 'Rp ' : '${st.currencyLabel(st.currency)} ',
    ).format(price);

    final fav = st.favorit.contains(produk.id);

    return Scaffold(
      appBar: AppBar(title: Text(produk.nama)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(produk.gambar, height: 240, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox(height: 240, child: Center(child: Icon(Icons.broken_image, size: 48))),
            ),
          ),
          const SizedBox(height: 12),
          Text(produk.nama, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          const SizedBox(height: 6),
          Text('Kategori: ${produk.kategori} • Material: ${produk.material}', style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 12),
          Text(priceStr, style: const TextStyle(color: Color(0xFF5B0A14), fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => context.read<AppState>().toggleFavorite(produk.id),
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
            label: Text(fav ? 'Hapus dari Favorit' : 'Tambah ke Favorit'),
          ),
        ],
      ),
    );
  }
}
