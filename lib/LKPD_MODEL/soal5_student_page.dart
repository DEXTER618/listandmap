import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal5_student_controller.dart';

class Soal5StudentPage extends StatelessWidget {
  Soal5StudentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal5Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 5: Sistem Kelulusan Siswa')),
      body: Column(
        children: [
          Obx(() => Container(
            padding: EdgeInsets.all(16),
            color: Colors.green.shade50,
            width: double.infinity,
            child: Text(
              'Total Siswa Lulus: ${controller.totalPassed} dari ${controller.students.length} siswa',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
              textAlign: TextAlign.center,
            ),
          )),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: controller.students.length,
              itemBuilder: (context, index) {
                final student = controller.students[index];
                return ListTile(
                  title: Text(student.name),
                  trailing: Chip(
                    label: Text(student.isPassed ? 'Lulus' : 'Tidak Lulus'),
                    backgroundColor: student.isPassed ? Colors.green.shade100 : Colors.red.shade100,
                  ),
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}
