import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'grade_controller.dart';

class GradePage extends StatelessWidget {
  GradePage({super.key});

  final controller = Get.put(GradeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nilai Siswa')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.namaController,
              decoration: InputDecoration(labelText: 'Nama Siswa'),
            ),
            TextField(
              controller: controller.nilaiController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Nilai'),
            ),
            ElevatedButton(
              onPressed: () {
                final nama = controller.namaController.text.trim();
                final nilai = double.tryParse(controller.nilaiController.text);

                if (nama.isNotEmpty && nilai != null) {
                  controller.tambahNilai(nama, nilai);
                  controller.namaController.clear();
                  controller.nilaiController.clear();
                }
              },
              child: Text('Tambah Nilai'),
            ),
            Divider(),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.grades.length,
                itemBuilder: (context, index) {
                  final nama = controller.grades.keys.elementAt(index);
                  final nilai = controller.grades[nama];

                  return ListTile(
                    title: Text(nama),
                    subtitle: Text('Nilai: ${nilai?.toStringAsFixed(2)}'),
                  );
                },
              )),
            ),
            Obx(() => Text(
              'Rata-rata: ${controller.averageGrade.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )),
          ],
        ),
      ),
    );
  }
}
