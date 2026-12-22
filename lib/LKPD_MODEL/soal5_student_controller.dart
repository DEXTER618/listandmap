import 'package:get/get.dart';
import 'package:listandmap/MODEL/student_model.dart';

class Soal5Controller extends GetxController {
  final students = <StudentModel>[
    StudentModel(name: "Siti", isPassed: true),
    StudentModel(name: "Andi", isPassed: false),
    StudentModel(name: "Dewi", isPassed: true),
    StudentModel(name: "Budi", isPassed: false),
  ].obs;

  int get totalPassed => students.where((s) => s.isPassed).length;
}
