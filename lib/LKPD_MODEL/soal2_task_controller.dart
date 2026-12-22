import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:listandmap/MODEL/task_model.dart';

class Soal2Controller extends GetxController {
  final tasks = <TaskModel>[
    TaskModel(id: "T01", title: "Belajar GetX Controller", isCompleted: false),
  ].obs;

  final titleController = TextEditingController();

  void addTask() {
    if (titleController.text.isNotEmpty) {
      final newId = "T0${tasks.length + 1}";
      tasks.add(TaskModel(id: newId, title: titleController.text));
      titleController.clear();
    }
  }

  void toggleTask(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    tasks.refresh();
  }
}
