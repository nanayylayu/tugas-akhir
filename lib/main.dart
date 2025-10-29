// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'state/app_state.dart';
// import 'views/beranda.dart';
// import 'views/login.dart';
// import 'views/splash.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => AppState()..init(),
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     const primary = Color(0xFF5B0A14);
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Or Blanc',
//       theme: ThemeData(
//         primaryColor: primary,
//         scaffoldBackgroundColor: const Color(0xFFFFF8EC),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: primary,
//           foregroundColor: Colors.white,
//           elevation: 0,
//         ),
//         bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//           backgroundColor: primary,
//           selectedItemColor: Color(0xFFFFF8EC),
//           unselectedItemColor: Colors.white70,
//           type: BottomNavigationBarType.fixed,
//         ),
//       ),
//       home: const SplashPage(),
//       routes: {
//         '/login': (_) => const LoginPage(),
//         '/home': (_) => const Beranda(), // ✅ Benar (huruf besar “B”)
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/app_state.dart';
import 'views/beranda.dart';
import 'views/login.dart';
import 'views/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Buat satu instance AppState & tunggu init() selesai sebelum runApp
  final appState = AppState();
  await appState.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => appState,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF5B0A14);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Or Blanc',
      theme: ThemeData(
        primaryColor: primary,
        scaffoldBackgroundColor: const Color(0xFFFFF8EC),
        appBarTheme: const AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: primary,
          selectedItemColor: Color(0xFFFFF8EC),
          unselectedItemColor: Colors.white70,
          type: BottomNavigationBarType.fixed,
        ),
      ),
      home: const SplashPage(),
      routes: {
        '/login': (_) => const LoginPage(),
        '/home': (_) => const Beranda(),
      },
    );
  }
}
