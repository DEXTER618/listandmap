import 'package:get/get.dart';

class PriceController extends GetxController {
  final itemPrices = <String, int>{
    'Laptop': 5000000,
    'Mouse': 150000,
    'Keyboard': 300000,
  }.obs;

  int get totalPrice {
    return itemPrices.values.fold(
      0,
          (total, harga) => total + harga,
    );
  }
}