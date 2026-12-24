import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/belanja_controller.dart';

class Soal1BelanjaView extends StatelessWidget {
  const Soal1BelanjaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BelanjaController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Soal 1: Daftar Belanja'),
        backgroundColor: Colors.teal,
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
                    controller: controller.textController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Barang (mis: Beras, Telur)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: controller.tambah,
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 16,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Daftar Belanjaan:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(
                () => controller.daftar_belanja.isEmpty
                    ? const Center(
                        child: Text(
                          'Belum ada barang di daftar belanja',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: controller.daftar_belanja.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text('${index + 1}'),
                              ),
                              title: Text(controller.daftar_belanja[index]),
                            ),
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
