class MedicineModel {
  final String id;
  final String name;
  bool isTaken;

  MedicineModel({
    required this.id,
    required this.name,
    this.isTaken = false,
  });
}
