import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TugasController extends GetxController {
  final belumSelesai = <String>[].obs;
  final selesai = <String>[].obs;
  final textController = TextEditingController();

  void tambah() {
    final judul = textController.text.trim();
    if (judul.isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Tugas tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.amber.shade100,
        colorText: Colors.black,
      );
      return;
    }

    if (belumSelesai.contains(judul) || selesai.contains(judul)) {
      Get.snackbar(
        'Peringatan',
        'Tugas sudah ada',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.black,
      );
      return;
    }

    belumSelesai.add(judul);
    textController.clear();
  }

  void tandaiSelesai(String judul) {
    belumSelesai.remove(judul);
    selesai.add(judul);
  }

  void hapus(String judul) {
    selesai.remove(judul);
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
