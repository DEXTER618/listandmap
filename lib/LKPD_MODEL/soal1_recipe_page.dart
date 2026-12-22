import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal1_recipe_controller.dart';

class Soal1RecipePage extends StatelessWidget {
  Soal1RecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal1Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 1: Katalog Resep Makanan (List)')),
      body: Obx(() => ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: controller.recipes.length,
        itemBuilder: (context, index) {
          final recipe = controller.recipes[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              title: Text(recipe.name, style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(recipe.category),
            ),
          );
        },
      )),
    );
  }
}
