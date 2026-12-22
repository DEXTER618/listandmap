import 'package:get/get.dart';
import 'package:listandmap/MODEL/history_model.dart';

class Soal8Controller extends GetxController {
  final histories = <HistoryModel>[
    HistoryModel(location: "Bandung"),
    HistoryModel(location: "Jakarta"),
    HistoryModel(location: "Surabaya"),
  ].obs;

  void clearHistory() {
    histories.clear();
  }
}
