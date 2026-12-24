import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BelanjaController extends GetxController {
  // ignore: non_constant_identifier_names
  final daftar_belanja = <String>[].obs;
  final textController = TextEditingController();

  void tambah() {
    final text = textController.text.trim();
    if (text.isNotEmpty) {
      daftar_belanja.add(text);
      textController.clear();
    }
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
