import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StokController extends GetxController {
  final jmlBuah = TextEditingController();
  final stok = <String, int>{'Apel': 10}.obs;

  void ubah(String k) {
    int? v = int.tryParse(jmlBuah.text);
    if (v != null) {
      stok[k] = v;
      jmlBuah.clear();
    }
  }

  void hapus(String k) => stok.remove(k);
}
