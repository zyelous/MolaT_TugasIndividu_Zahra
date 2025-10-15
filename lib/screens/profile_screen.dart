import 'package:flutter/material.dart';

/// Halaman Profil Pengguna (versi scrollable)
/// Menggunakan ListView.separated agar halaman bisa di-scroll
/// dan setiap menu otomatis dipisahkan oleh garis pembatas.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar menu profil
    final List<Map<String, dynamic>> menuItems = [
      {'icon': Icons.settings, 'title': 'Settings'},
      {'icon': Icons.info_outline, 'title': 'About'},
      {'icon': Icons.phone, 'title': 'Phone Number'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF80442D),
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Bagian atas: foto & info pengguna
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/kucing.png'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Zia',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'ziacantik@gmail.com',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Expanded supaya ListView bisa scroll di ruang tersisa
            Expanded(
              child: ListView.separated(
                itemCount: menuItems.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return ListTile(
                    leading: Icon(item['icon'], color: Colors.brown),
                    title: Text(item['title']),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Aksi setiap menu bisa diatur di sini
                    },
                  );
                },
              ),
            ),

            // Tombol logout di bagian bawah
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF80442D),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text(
                'Logout',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
