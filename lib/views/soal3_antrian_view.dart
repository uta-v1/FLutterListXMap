import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/antrian_controller.dart';

class Soal3AntrianView extends StatelessWidget {
  const Soal3AntrianView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AntrianController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Soal 3: Antrian Kasir'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Status Card
            Obx(
              () => Card(
                color: Colors.orange.shade50,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'Nomor Sedang Dipanggil:',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        controller.sedangDipanggil.value == 0
                            ? '-'
                            : '${controller.sedangDipanggil.value}',
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Sisa Antrian: ${controller.antrian.length} orang',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: controller.ambilNomor,
                  icon: const Icon(Icons.add_circle),
                  label: const Text('Ambil Nomor'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: controller.panggil,
                  icon: const Icon(Icons.campaign),
                  label: const Text('Panggil'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: controller.reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Daftar Nomor Menunggu (Ketuk item untuk panggil):',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(
                () => controller.antrian.isEmpty
                    ? const Center(
                        child: Text(
                          'Antrian kosong',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: controller.antrian.length,
                        itemBuilder: (context, index) {
                          final nomor = controller.antrian[index];
                          return Wrap(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  controller.panggil();
                                },
                                child: Card(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: Colors.orange,
                                      foregroundColor: Colors.white,
                                      child: Text('$nomor'),
                                    ),
                                    title: Text('Nomor Antrian #$nomor'),
                                    trailing: const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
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
