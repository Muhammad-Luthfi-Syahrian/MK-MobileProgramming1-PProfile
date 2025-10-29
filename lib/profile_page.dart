import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Foto profil
              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/profile.png'),
              ),
              const SizedBox(height: 20),

              // Nama
              const Text(
                'Muhammad Luthfi Syahrian',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              // NIM dan Jurusan
              const Text(
                'NIM: 2024102024 | Teknik Informatika',
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
              const SizedBox(height: 20),

              // Deskripsi singkat
              const Text(
                'Saya Muhammad Luthfi Syahrian Mahasiswa dari Universitas Safin Pati '
                'Program studi Teknik Informatika dan Fakultas Ilmu Komputer.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),

              // Tombol hubungi saya
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Terima kasih sudah mengunjungi profil saya!'),
                    ),
                  );
                },
                icon: const Icon(Icons.email),
                label: const Text('Hubungi Saya'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}