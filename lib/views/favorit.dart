import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import 'detail_produk.dart';

class FavoritPage extends StatelessWidget {
  const FavoritPage({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<AppState>();
    final items = st.produk.where((p) => st.favorit.contains(p.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorit')),
      body: items.isEmpty
          ? const Center(child: Text('Belum ada produk favorit'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemBuilder: (_, i) => ListTile(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailProduk(produk: items[i]))),
                leading: CircleAvatar(backgroundImage: AssetImage(items[i].gambar)),
                title: Text(items[i].nama),
                subtitle: Text('ID: ${items[i].id}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => context.read<AppState>().toggleFavorite(items[i].id),
                ),
              ),
              separatorBuilder: (_, __) => const Divider(),
              itemCount: items.length,
            ),
    );
  }
}
