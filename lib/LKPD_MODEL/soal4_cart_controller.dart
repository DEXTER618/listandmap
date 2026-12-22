import 'package:get/get.dart';
import 'package:listandmap/MODEL/cart_model.dart';

class Soal4Controller extends GetxController {
  final cartItems = <CartModel>[
    CartModel(id: "C01", name: "Sepatu"),
    CartModel(id: "C02", name: "Tas"),
    CartModel(id: "C03", name: "Jaket"),
  ].obs;

  void removeById(String id) {
    cartItems.removeWhere((item) => item.id == id);
  }
}
