import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/tugas_controller.dart';

class Soal4TugasView extends StatelessWidget {
  const Soal4TugasView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TugasController());

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text('To-Do List (${controller.belumSelesai.length})'),
        ),
        backgroundColor: Colors.purple,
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
                      labelText: 'Nama Tugas Baru',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: controller.tambah,
                  icon: const Icon(Icons.add_task),
                  label: const Text('Tambah'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section 1: Belum Selesai
                    const Text(
                      'Belum Selesai (Ketuk tugas untuk menandai selesai):',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.purple,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Obx(
                      () => controller.belumSelesai.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                'Tidak ada tugas yang belum selesai',
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.belumSelesai.length,
                              itemBuilder: (context, index) {
                                final judul = controller.belumSelesai[index];
                                return Wrap(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        controller.tandaiSelesai(judul);
                                      },
                                      child: Card(
                                        margin: const EdgeInsets.symmetric(
                                          vertical: 4,
                                        ),
                                        child: ListTile(
                                          leading: const Icon(
                                            Icons.check_box_outline_blank,
                                            color: Colors.purple,
                                          ),
                                          title: Text(judul),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                    ),
                    const Divider(height: 30, thickness: 1),
                    // Section 2: Selesai
                    const Text(
                      'Selesai:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Obx(
                      () => controller.selesai.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                'Belum ada tugas yang selesai',
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.selesai.length,
                              itemBuilder: (context, index) {
                                final judul = controller.selesai[index];
                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  child: ListTile(
                                    leading: const Icon(
                                      Icons.check_box,
                                      color: Colors.green,
                                    ),
                                    title: Text(
                                      judul,
                                      style: const TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () {
                                        controller.hapus(judul);
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
