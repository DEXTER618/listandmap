import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'antrian_controller.dart';

class AntrianPage extends StatelessWidget {
  AntrianPage({super.key});

  final controller = Get.put(AntrianController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Antrian Kasir'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() => Card(
              child: ListTile(
                title: Text('Nomor Dipanggil'),
                subtitle: Text(
                  controller.nomorDipanggil.value == 0
                      ? 'Belum ada nomor'
                      : 'Nomor ${controller.nomorDipanggil.value}',
                ),
              ),
            )),

            Obx(() => Text(
              'Sisa Antrian: ${controller.antrian.length}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )),

            SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: controller.ambilNomor,
                    child: Text('Ambil Nomor'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: controller.panggil,
                    child: Text('Panggil'),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8),

            ElevatedButton(
              onPressed: controller.reset,
              child: Text('Reset Antrian'),
            ),

            Divider(),

            Text(
              'Daftar Antrian',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.antrian.length,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () {
                      controller.panggil();
                    },
                    child: ListTile(
                      leading: Icon(Icons.people),
                      title: Text(
                        'Nomor Antrian ${controller.antrian[i]}',
                      ),
                    ),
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
