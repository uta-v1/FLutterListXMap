import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/absen_controller.dart';

class Soal2AbsenView extends StatelessWidget {
  const Soal2AbsenView({super.key});

  @override
  Widget build(BuildContext context) {
    final ac = Get.put(AbsenController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Soal 2: Absensi Kelas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: ac.textController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Siswa',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: ac.tambah,
                  icon: const Icon(Icons.person_add),
                  label: const Text('Tambah'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Daftar Kehadiran Siswa (Ketuk item/ikon untuk menghapus):',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(
                () => ac.absen.isEmpty
                    ? const Center(
                        child: Text(
                          'Daftar absensi kosong',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: ac.absen.length,
                        itemBuilder: (context, i) {
                          // Menurut petunjuk Soal 2 LKPD poin d:
                          // yang di-return adalah Wrap -> GestureDetector (onTap: ac.kurang(i)) -> ListTile
                          return Wrap(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  ac.kurang(i);
                                },
                                child: Card(
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  child: ListTile(
                                    leading: const Icon(Icons.person),
                                    title: Text(ac.absen[i]),
                                    trailing: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
