import 'package:get/get.dart';
import 'package:listandmap/MODEL/recipe_model.dart';

class Soal1Controller extends GetxController {
  final recipes = <RecipeModel>[
    RecipeModel(name: "Nasi Goreng", category: "Utama"),
    RecipeModel(name: "Es Teh", category: "Minuman"),
    RecipeModel(name: "Sate Ayam", category: "Utama"),
    RecipeModel(name: "Jus Alpukat", category: "Minuman"),
  ].obs;
}
