import 'package:flutter/material.dart';

/// Halaman Dashboard
/// Menampilkan daftar hewan yang dapat diadopsi.
/// Terdapat fitur pencarian, filter kategori, dan tombol navigasi ke profil.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Controller untuk kolom pencarian
  final _searchController = TextEditingController();

  // Kategori hewan yang dipilih
  String _selected = 'Cats';

  // Daftar data hewan (dummy data untuk contoh)
  final pets = [
    {'name': 'Abdul', 'image': 'assets/images/manatahan.png', 'distance': '2km', 'category': 'Cats'},
    {'name': 'Wooly', 'image': 'assets/images/wooly.png', 'distance': '5km', 'category': 'Dogs'},
    {'name': 'Buddy', 'image': 'assets/images/keyinci.png', 'distance': '1km', 'category': 'Rabbits'},
    {'name': 'Jarwo', 'image': 'assets/images/burung.png', 'distance': '3km', 'category': 'Birds'},
  ];

  @override
  Widget build(BuildContext context) {
    // Filter daftar hewan sesuai kategori yang dipilih
    final filtered = pets.where((p) => p['category'] == _selected).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF80442D),
        title: const Text(
          'Adopt a Friend',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Tombol menuju halaman profil
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kolom Pencarian
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for pets...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: const Icon(Icons.mic, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Pilihan kategori hewan
            const Text(
              'Choose an animal',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Deretan chip kategori hewan
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['Cats', 'Dogs', 'Rabbits', 'Birds'].map((category) {
                final selected = _selected == category;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Center(
                        child: Text(
                          category,
                          style: TextStyle(
                            color: selected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                      selected: selected,
                      showCheckmark: false,
                      selectedColor: const Color(0xFF80442D),
                      onSelected: (_) => setState(() => _selected = category),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Daftar hewan berdasarkan kategori yang dipilih
            Expanded(
              child: ListView(
                children: filtered.map((pet) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Gambar hewan
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.brown, width: 2),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                pet['image']!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Nama dan jarak hewan
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  pet['name']!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Distance ${pet['distance']}',
                                  style: const TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                          ),

                          // Tombol adopsi
                          ElevatedButton(
                            onPressed: () {
                              // Aksi adopsi (belum diimplementasikan)
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF80442D),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Adopt',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
