import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:listandmap/MODEL/user_model.dart';

class Soal3Controller extends GetxController {
  final user = UserModel(name: "Budi", email: "budi@mail.com").obs;

  final nameController = TextEditingController(text: "Budi Santoso");
  final emailController = TextEditingController(text: "budi.santoso@mail.com");

  void updateProfile() {
    user.update((val) {
      if (val != null) {
        val.name = nameController.text;
        val.email = emailController.text;
      }
    });
  }
}
