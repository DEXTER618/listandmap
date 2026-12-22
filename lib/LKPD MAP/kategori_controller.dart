import 'package:get/get.dart';

class KategoriController extends GetxController {
  final kategori = <String, String>{
    'Makanan': 'Nasi Goreng',
    'Minuman': 'Es Teh',
    'Camilan': 'Keripik',
  }.obs;
}