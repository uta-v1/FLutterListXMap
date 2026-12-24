import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/soal1_belanja_view.dart';
import 'views/soal2_absen_view.dart';
import 'views/soal3_antrian_view.dart';
import 'views/soal4_tugas_view.dart';
import 'views/soal5_keranjang_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'LKPD List Reaktif GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainMenuPage(),
    );
  }
}

class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LKPD List Reaktif di GetX'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Student / Identitas Info Card
            Card(
              color: Colors.deepPurple.shade50,
              elevation: 2,
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lembar Kerja Peserta Didik (LKPD)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text('Materi: List Reaktif di GetX (Flutter)'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pilih Soal / Fitur:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildMenuItem(
              context,
              title: 'Soal 1: Daftar Belanja',
              subtitle: 'Konsep: dasar .obs, add, Obx + ListView.builder',
              icon: Icons.shopping_cart,
              color: Colors.teal,
              targetPage: const Soal1BelanjaView(),
            ),
            _buildMenuItem(
              context,
              title: 'Soal 2: Absensi Kelas',
              subtitle: 'Konsep: removeAt(i), Wrap + GestureDetector',
              icon: Icons.how_to_reg,
              color: Colors.indigo,
              targetPage: const Soal2AbsenView(),
            ),
            _buildMenuItem(
              context,
              title: 'Soal 3: Antrian Kasir',
              subtitle: 'Konsep: list int, add, panggil, clear, counter',
              icon: Icons.confirmation_number,
              color: Colors.deepOrange,
              targetPage: const Soal3AntrianView(),
            ),
            _buildMenuItem(
              context,
              title: 'Soal 4: To-Do List (2 Daftar)',
              subtitle: 'Konsep: list String, add, remove, contains, snackbar',
              icon: Icons.playlist_add_check,
              color: Colors.purple,
              targetPage: const Soal4TugasView(),
            ),
            _buildMenuItem(
              context,
              title: 'Soal 5: Keranjang Belanja',
              subtitle: 'Konsep: list int, add, clear, fold (total & length)',
              icon: Icons.shopping_bag,
              color: Colors.blueAccent,
              targetPage: const Soal5KeranjangView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget targetPage,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          foregroundColor: Colors.white,
          child: Icon(icon),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Get.to(() => targetPage);
        },
      ),
    );
  }
}
