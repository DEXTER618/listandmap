import 'package:get/get.dart';
import 'package:flutter/material.dart';

class BelanjaController extends GetxController {
  var daftar = <String>[].obs;
  var textC = TextEditingController();

  void tambah() {
    daftar.add(textC.text);
    textC.clear();
  }
}
