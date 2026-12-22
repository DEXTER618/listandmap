import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'blj_con.dart';

class BljPg extends StatelessWidget {
  BljPg({super.key});

  final c = Get.put(BljCon());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Belanja X')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: c.textC),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: c.tambah,
              child: Text('Simpan'),
            ),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: c.daftar.length,
                itemBuilder: (context, i) {
                  return Text(c.daftar[i]);
                },
              )),
            ),
          ],
        ),
      ),
    );
  }
}
