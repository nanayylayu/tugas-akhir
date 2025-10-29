import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});
  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final kesanC = TextEditingController();
  final pesanC = TextEditingController();

  @override
  void dispose() { kesanC.dispose(); pesanC.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final st = context.watch<AppState>();
    final idx = st.activeIndex;
    final acc = (idx != null && idx < st.accounts.length) ? st.accounts[idx] : null;

    if (acc == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profil')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
            child: const Text('Login untuk melihat profil'),
          ),
        ),
      );
    }

    kesanC.text = acc.kesan ?? '';
    pesanC.text = acc.pesan ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: const Color(0xFF5B0A14),
              child: Text(acc.nama.isNotEmpty ? acc.nama[0] : '?',
                  style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 12),
          Center(child: Text(acc.nama, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
          Center(child: Text('NIM: ${acc.nim}')),
          const SizedBox(height: 16),
          TextField(controller: kesanC, decoration: const InputDecoration(labelText: 'Kesan')),
          const SizedBox(height: 8),
          TextField(controller: pesanC, decoration: const InputDecoration(labelText: 'Pesan')),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () async {
              acc.kesan = kesanC.text; acc.pesan = pesanC.text;
              await st.addAccount(acc);      // simpan ulang list (cara praktis)
              await st.setActive(st.activeIndex!); // pastikan index aktif tersimpan
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil diperbarui')));
            },
            child: const Text('Simpan'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () async {
              await st.logout();
              if (!mounted) return;
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Keluar'),
          )
        ],
      ),
    );
  }
}
