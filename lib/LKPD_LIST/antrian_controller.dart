
import 'package:get/get.dart';

class AntrianController extends GetxController {
  final antrian = <int>[].obs;

  final nomorDipanggil = 0.obs;

  int counter = 0;

  void ambilNomor() {
    counter++;
    antrian.add(counter);
  }

  void panggil() {
    if (antrian.isNotEmpty) {
      nomorDipanggil.value = antrian.first;
      antrian.remove(antrian.first);
    }
  }

  void reset() {
    antrian.clear();
    nomorDipanggil.value = 0;
    counter = 0;
  }
}
