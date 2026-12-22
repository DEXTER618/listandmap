import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal9_feedback_controller.dart';

class Soal9FeedbackPage extends StatelessWidget {
  Soal9FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal9Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 9: Rata-Rata Rating Pengguna')),
      body: Column(
      children: [
          Obx(() => Container(
            padding: EdgeInsets.all(20),
            color: Colors.amber.shade50,
            width: double.infinity,
            child: Column(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 40),
                SizedBox(height: 8),
                Text(
                  'Rata-Rata Skor: ${controller.averageRating.toStringAsFixed(1)}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          )),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: controller.feedbacks.length,
              itemBuilder: (context, index) {
                final fb = controller.feedbacks[index];
                return ListTile(
                  leading: Icon(Icons.rate_review),
                  title: Text('Rating: ${fb.rating}'),
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}
