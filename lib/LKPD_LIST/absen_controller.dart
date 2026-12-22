import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AbsenController extends GetxController {
  final absen = <String>[].obs;
  final namaController = TextEditingController();

  void tambah() {
    if (namaController.text.trim().isNotEmpty) {
      absen.add(namaController.text.trim());
      namaController.clear();
    }
  }

  void kurang(int index) {
    absen.removeAt(index);
  }
}
