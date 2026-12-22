import 'package:get/get.dart';

class FilterController extends GetxController {
  final activeFilters = <String, String>{
    'Kategori': 'Elektronik',
    'Harga': 'Murah',
    'Merek': 'Samsung',
  }.obs;

  void clearFilters() {
    activeFilters.clear();
  }
}