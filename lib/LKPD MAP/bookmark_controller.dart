import 'package:get/get.dart';

class BookmarkController extends GetxController {
  final bookmarks = <String, String>{
    'Google': 'https://google.com',
    'YouTube': 'https://youtube.com',
    'GitHub': 'https://Github.com',
  }.obs;

  void removeBookmark(String nama) {
    bookmarks.remove(nama);
  }
}