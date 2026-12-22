import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal4_cart_controller.dart';

class Soal4CartPage extends StatelessWidget {
  Soal4CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal4Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 4: Hapus Keranjang Berdasarkan ID')),
      body: Obx(() => ListView.builder(
        itemCount: controller.cartItems.length,
        itemBuilder: (context, index) {
          final item = controller.cartItems[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Text(item.id)),
              title: Text(item.name),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => controller.removeById(item.id),
              ),
            ),
          );
        },
      )),
    );
  }
}
