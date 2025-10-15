import 'package:flutter/material.dart';
import 'dart:async';

/// SplashScreen
/// Halaman pembuka aplikasi yang akan muncul beberapa detik
/// sebelum otomatis berpindah ke halaman login.
class SplashScreen extends StatefulWidget {
  static const String route = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Jalankan fungsi navigasi ke halaman login
    _navigateToLogin();
  }

  /// Fungsi untuk navigasi otomatis ke halaman login
  /// setelah delay selama 5 detik.
  void _navigateToLogin() {
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return; // Pastikan widget masih aktif
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF), // Latar belakang putih
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo atau ilustrasi utama aplikasi
            Image.asset(
              'assets/images/girl.png',
              height: 150,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 50),

            // Indikator loading selama splash screen tampil
            const CircularProgressIndicator(
              color: Color(0xFF80442D),
            ),
            const SizedBox(height: 16),

            // Teks tambahan di bawah indikator
            const Text(
              'Adopt A Friend...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.brown,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
