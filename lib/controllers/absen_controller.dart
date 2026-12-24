import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AbsenController extends GetxController {
  final absen = <String>[
    'Lionel',
    'Mumtazz',
    'Abdi',
    'Dewi',
  ].obs;

  final textController = TextEditingController();

  void tambah() {
    final text = textController.text.trim();
    if (text.isNotEmpty) {
      absen.add(text);
      textController.clear();
    }
  }

  void kurang(int i) {
    if (i >= 0 && i < absen.length) {
      absen.removeAt(i);
    }
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
