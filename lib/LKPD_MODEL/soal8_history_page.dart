import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal8_history_controller.dart';

class Soal8HistoryPage extends StatelessWidget {
  Soal8HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal8Controller());

    return Scaffold(
      appBar: AppBar(
        title: Text('Soal 8: Bersihkan Riwayat (Clear All)'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_sweep),
            onPressed: controller.clearHistory,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.histories.isEmpty) {
          return Center(child: Text('Riwayat kosong'));
        }
        return ListView.builder(
          itemCount: controller.histories.length,
          itemBuilder: (context, index) {
            final h = controller.histories[index];
            return ListTile(
              leading: Icon(Icons.history),
              title: Text(h.location),
            );
          },
        );
      }),
    );
  }
}
