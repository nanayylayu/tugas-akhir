import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      final state = context.read<AppState>();
      if (state.activeIndex != null && state.activeIndex! < state.accounts.length) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset('assets/logo.png', width: 120),
          const SizedBox(height: 16),
          const Text('Or Blanc', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF5B0A14))),
        ]),
      ),
    );
  }
}
