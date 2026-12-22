import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:listandmap/TODO/contodo.dart';

class viewtodo extends StatelessWidget {
  viewtodo({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(Contodo());

    return Scaffold(
      appBar: AppBar(
        title: Text('Todo List'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: c.textController,
                    decoration: InputDecoration(
                      labelText: 'Tambah Todo Baru',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: c.add,
                  child: Text('Tambah'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: c.todos.length,
              itemBuilder: (_, i) => ListTile(
                title: Text(c.todos[i]),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => c.remove(i),
                ),
              ),
            )),
          ),
        ],
      ),
    );
  }
}
