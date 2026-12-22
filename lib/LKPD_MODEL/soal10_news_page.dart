import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal10_news_controller.dart';

class Soal10NewsPage extends StatelessWidget {
  Soal10NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal10Controller());

    return Scaffold(
      appBar: AppBar(
        title: Text('Soal 10: Batch Add Berita (addAll)'),
        actions: [
          IconButton(
            icon: Icon(Icons.cloud_download),
            onPressed: controller.fetchMoreNews,
            tooltip: 'Load More',
          ),
        ],
      ),
      body: Obx(() => ListView.builder(
        itemCount: controller.newsList.length,
        itemBuilder: (context, index) {
          final news = controller.newsList[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: Icon(Icons.article),
              title: Text(news.title),
            ),
          );
        },
      )),
    );
  }
}
