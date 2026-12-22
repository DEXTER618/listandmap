import 'package:get/get.dart';
import 'package:listandmap/MODEL/news_model.dart';

class Soal10Controller extends GetxController {
  final newsList = <NewsModel>[
    NewsModel(title: "Berita 1"),
  ].obs;

  void fetchMoreNews() {
    final newItems = [
      NewsModel(title: "Berita 2"),
      NewsModel(title: "Berita 3"),
    ];
    newsList.addAll(newItems);
  }
}
