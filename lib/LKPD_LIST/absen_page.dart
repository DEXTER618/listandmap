import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'absen_controller.dart';

class AbsenPage extends StatelessWidget {
  AbsenPage({super.key});

  final controller = Get.put(AbsenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Absensi Kelas'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.namaController,
              decoration: InputDecoration(
                labelText: 'Nama Siswa',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.tambah,
              child: Text('Tambah Siswa'),
            ),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.absen.length,
                itemBuilder: (context, i) {
                  return Wrap(
                    children: [
                      GestureDetector(
                        onTap: () {
                          controller.kurang(i);
                        },
                        child: ListTile(
                          title: Text(controller.absen[i]),
                          trailing: Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              )),
            ),
          ],
        ),
      ),
    );
  }
}
