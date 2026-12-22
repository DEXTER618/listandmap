import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'cart_controller.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final z = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Keranjang Belanja')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: z.idController,
              decoration: InputDecoration(labelText: 'ID Barang'),
            ),
            SizedBox(height: 10),
            TextField(
              controller: z.nameController,
              decoration: InputDecoration(labelText: 'Nama Barang'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (z.idController.text.trim().isNotEmpty &&
                    z.nameController.text.trim().isNotEmpty) {
                   z.addItem(
                    z.idController.text.trim(),
                    z.nameController.text.trim(),
                  );
                  z.idController.clear();
                  z.nameController.clear();
                }
              },
              child: Text('Tambah Barang'),
            ),
            Divider(),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: z.cartItems.length,
                itemBuilder: (context, index) {
                  final id = z.cartItems.keys.elementAt(index);
                  return ListTile(
                    title: Text(z.cartItems[id] ?? ''),
                    subtitle: Text('ID: $id'),
                  );
                },
              )),
            ),
          ],
        ),
      ),
    );
  }
}