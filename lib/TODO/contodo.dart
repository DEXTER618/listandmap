import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Contodo extends GetxController {
  final todos = <String>[].obs;
  final textController = TextEditingController();

  void add() {
    if (textController.text.isNotEmpty) {
      todos.add(textController.text);
      textController.clear();
    }
  }

  void remove(int i) {
    todos.removeAt(i);
  }
}
