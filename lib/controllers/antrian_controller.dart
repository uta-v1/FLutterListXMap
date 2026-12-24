import 'package:get/get.dart';

class AntrianController extends GetxController {
  final antrian = <int>[].obs;
  final sedangDipanggil = 0.obs;
  int _counter = 0;

  void ambilNomor() {
    _counter++;
    antrian.add(_counter);
  }

  void panggil() {
    if (antrian.isNotEmpty) {
      sedangDipanggil.value = antrian.first;
      antrian.remove(antrian.first);
    }
  }

  void reset() {
    antrian.clear();
    sedangDipanggil.value = 0;
    _counter = 0;
  }
}
