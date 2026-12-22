import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GradeController extends GetxController {
  final grades = <String, double>{
    'Andi': 85.0,
    'Budi': 90.0,
    'Citra': 88.0,
  }.obs;

  final namaController = TextEditingController();
  final nilaiController = TextEditingController();

  double get averageGrade {
    if (grades.isEmpty) return 0;

    return grades.values.reduce((a, b) => a + b) / grades.length;
  }

  void tambahNilai(String nama, double nilai) {
    grades[nama] = nilai;
  }
}
