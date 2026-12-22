import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bookmark_controller.dart';

class BookmarkPage extends StatelessWidget {
  BookmarkPage({super.key});

  final L = Get.put(BookmarkController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bookmark')),
      body: Obx(() => ListView.builder(
        itemCount: L.bookmarks.length,
        itemBuilder: (context, index) {
          final nama = L.bookmarks.keys.elementAt(index);
          final url = L.bookmarks[nama];

          return ListTile(
            title: Text(nama),
            subtitle: Text(url ?? ''),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => L.removeBookmark(nama),
            ),
          );
        },
      )),
    );
  }
}