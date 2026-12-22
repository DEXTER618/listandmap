import 'package:get/get.dart';

class AttendanceController extends GetxController {
  final attendance = <String, String>{
    'Andi': 'Hadir',
    'Budi': 'Izin',
    'Citra': 'Hadir',
    'Dina': 'Sakit',
  }.obs;

  int get jumlahHadir {
    return attendance.values.where((status) => status == 'Hadir').length;
  }
}