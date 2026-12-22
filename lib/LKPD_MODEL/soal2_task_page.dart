import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal2_task_controller.dart';

class Soal2TaskPage extends StatelessWidget {
  Soal2TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal2Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 2: Tambah Model ke List (To-Do)')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.titleController,
                    decoration: InputDecoration(
                      labelText: 'Judul Tugas Baru',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: controller.addTask,
                  child: Text('Tambah'),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.tasks.length,
                itemBuilder: (context, index) {
                  final task = controller.tasks[index];
                  return Card(
                    child: ListTile(
                      leading: Text(task.id),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      trailing: Checkbox(
                        value: task.isCompleted,
                        onChanged: (_) => controller.toggleTask(index),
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
