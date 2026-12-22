import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'todo_controller.dart';

class TodoPage extends StatelessWidget {
  TodoPage({super.key});

  final controller = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
          'To-Do List (${controller.belumSelesai.length})',
        )),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.tugasController,
              decoration: InputDecoration(
                labelText: 'Nama Tugas',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.tambah,
              child: Text('Tambah Tugas'),
            ),
            SizedBox(height: 15),
            Text(
              'Belunn Selesai',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.belumSelesai.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(controller.belumSelesai[index]),
                  trailing: IconButton(
                    icon: Icon(Icons.check_circle),
                    onPressed: () => controller.tandaiSelesai(index),
                  ),
                ),
              )),
            ),
            Divider(),
            Text(
              'Selesai',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.selesai.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(controller.selesai[index]),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => controller.hapus(index),
                  ),
                ),
              )),
            ),
          ],
        ),
      ),
    );
  }
}
