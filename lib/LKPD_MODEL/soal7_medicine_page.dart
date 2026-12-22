import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal7_medicine_controller.dart';

class Soal7MedicinePage extends StatelessWidget {
  Soal7MedicinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal7Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 7: Checklist Pengingat Obat')),
      body: Obx(() => ListView.builder(
        itemCount: controller.medicines.length,
        itemBuilder: (context, index) {
          final med = controller.medicines[index];
          return CheckboxListTile(
            title: Text(med.name, style: TextStyle(decoration: med.isTaken ? TextDecoration.lineThrough : null)),
            subtitle: Text('ID: ${med.id}'),
            value: med.isTaken,
            onChanged: (_) => controller.toggleTaken(index),
          );
        },
      )),
    );
  }
}
