import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodoController extends GetxController {
  final belumSelesai = <String>[].obs;
  final selesai = <String>[].obs;
  final tugasController = TextEditingController();

  void tambah() {
    final tugas = tugasController.text;
    if (tugas.trim().isEmpty) {
      Get.snackbar('Peringatan', 'Tugas tidak boleh kosong');
    } else if (belumSelesai.contains(tugas) ||
        selesai.contains(tugas)) {
      Get.snackbar('Peringatan', 'Tugas sudah ada');
    } else {
      belumSelesai.add(tugas);
      tugasController.clear();
    }
  }

  void tandaiSelesai(int index) {
    final tugas = belumSelesai.removeAt(index);
    selesai.add(tugas);
  }

  void hapus(int index) {
    selesai.removeAt(index);
  }
}
