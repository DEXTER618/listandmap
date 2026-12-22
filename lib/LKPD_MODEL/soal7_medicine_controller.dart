import 'package:get/get.dart';
import 'package:listandmap/MODEL/medicine_model.dart';

class Soal7Controller extends GetxController {
  final medicines = <MedicineModel>[
    MedicineModel(id: "M01", name: "Paracetamol", isTaken: false),
    MedicineModel(id: "M02", name: "Vitamin C", isTaken: true),
    MedicineModel(id: "M03", name: "Antasida", isTaken: false),
  ].obs;

  void toggleTaken(int index) {
    medicines[index].isTaken = !medicines[index].isTaken;
    medicines.refresh();
  }
}
