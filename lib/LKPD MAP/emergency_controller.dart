import 'package:get/get.dart';

class EmergencyController extends GetxController {
  final emergencyContacts = <String, String>{}.obs;

  void importContacts() {
    emergencyContacts.addAll({
      'Polisi': '110',
      'Ambulans': '118',
      'Pemadam Kebakaran': '113',
      'SAR': '115',
    });
  }
}