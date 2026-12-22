import 'package:get/get.dart';

class KeranjangController extends GetxController {
  final keranjang = <int>[].obs;

  void beli(int harga) {
    keranjang.add(harga);
  }

  void kosongkan() {
    keranjang.clear();
  }

  int get jumlahItem => keranjang.length;

  int get total {
    return keranjang.fold(0, (sum, harga) => sum + harga);
  }
}