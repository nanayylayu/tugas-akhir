// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../state/app_state.dart';
// import 'login.dart';
// import 'katalog.dart';
// import 'profil.dart';
// import 'favorit.dart';

// class Beranda extends StatefulWidget {
//   const Beranda({super.key});

//   @override
//   State<Beranda> createState() => _BerandaState();
// }

// class _BerandaState extends State<Beranda> {
//   int _selectedIndex = 0;

//   final List<Widget> _pages = const [
//     Katalog(),
//     FavoritPage(),
//     ProfilPage(),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     const primary = Color(0xFF5B0A14);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Or Blanc'),
//         centerTitle: true,
//         backgroundColor: primary,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             tooltip: 'Logout',
//             onPressed: () async {
//               final state = context.read<AppState>();
//               await state.logout(); // pastikan AppState punya fungsi logout
//               if (!mounted) return;
//               Navigator.pushReplacement(
//                 context,
//                 PageRouteBuilder(
//                   transitionDuration: const Duration(milliseconds: 600),
//                   pageBuilder: (_, __, ___) => const LoginPage(),
//                   transitionsBuilder: (_, anim, __, child) =>
//                       FadeTransition(opacity: anim, child: child),
//                 ),
//               );
//             },
//           )
//         ],
//       ),
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: primary,
//         selectedItemColor: const Color(0xFFFFF8EC),
//         unselectedItemColor: Colors.white70,
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Katalog'),
//           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorit'),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import 'login.dart';
import 'katalog.dart';
import 'profil.dart';
import 'favorit.dart';

class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  State<Beranda> createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  int _selectedIndex = 0;

  // 🔹 Halaman yang akan ditampilkan di BottomNavigationBar
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = const [
      Katalog(),
      FavoritPage(),
      ProfilPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF5B0A14);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Or Blanc',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: primary,
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              // 🔹 Logout melalui AppState
              final state = context.read<AppState>();
              await state.logout();

              // 🔹 Hindari error setelah navigasi
              if (!mounted) return;

              // 🔹 Arahkan kembali ke halaman login
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 600),
                  pageBuilder: (_, __, ___) => const LoginPage(),
                  transitionsBuilder: (_, anim, __, child) =>
                      FadeTransition(opacity: anim, child: child),
                ),
              );
            },
          )
        ],
      ),

      // 🔹 Isi halaman bergantung pada tab yang aktif
      body: _pages[_selectedIndex],

      // 🔹 Navigasi bawah
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: primary,
        selectedItemColor: const Color(0xFFFFF8EC),
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed, // ✅ agar label tidak berpindah
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Katalog',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
