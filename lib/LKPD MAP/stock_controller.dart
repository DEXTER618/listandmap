import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StockController extends GetxController {
  final stockMap = <String, int>{
    'Laptop': 10,
    'Mouse': 25,
    'Keyboard': 15,
  }.obs;

  final namaController = TextEditingController();
  final jumlahController = TextEditingController();

  void updateStock(String nama, int jumlah) {
    stockMap[nama] = jumlah;
  }
}
