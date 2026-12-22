import 'package:get/get.dart';
import 'package:listandmap/MODEL/order_item_model.dart';

class Soal6Controller extends GetxController {
  final orders = <OrderItemModel>[
    OrderItemModel(title: "Ayam Bakar", price: 20000, qty: 2),
    OrderItemModel(title: "Es Jeruk", price: 5000, qty: 3),
  ].obs;

  double get totalPrice => orders.fold(0, (sum, item) => sum + (item.price * item.qty));
}
