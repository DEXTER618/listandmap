import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'belanja_controller.dart';

class BelanjaPage extends StatelessWidget {
  BelanjaPage({super.key});

  final c = Get.put(BelanjaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Belanja')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: c.textC),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: c.tambah,
              child: Text('Tambah'),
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
