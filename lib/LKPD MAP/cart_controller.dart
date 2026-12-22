import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final cartItems = <String, String>{}.obs;

  final idController = TextEditingController();
  final nameController = TextEditingController();

  void addItem(String id, String name) {
    cartItems[id] = name;
  }
}