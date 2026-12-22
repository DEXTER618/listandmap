import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'keranjang_controller.dart';

class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final controller = Get.put(KeranjangController());

  String rupiah(int angka) {
    return 'Rp ${angka.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Keranjang Belanja')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => controller.beli(15000),
              child: Text('Beli Kopi - Rp 15.000'),
            ),
            ElevatedButton(
              onPressed: () => controller.beli(10000),
              child: Text('Beli Teh - Rp 10.000'),
            ),
            ElevatedButton(
              onPressed: () => controller.beli(20000),
              child: Text('Beli Susu - Rp 20.000'),
            ),
            Divider(),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.keranjang.length,
                itemBuilder: (context, index) => ListTile(
                  leading: Icon(Icons.shopping_cart),
                  title: Text(
                    'Item ${index + 1}',
                  ),
                  subtitle: Text(
                    rupiah(controller.keranjang[index]),
                  ),
                ),
              )),
            ),
            Obx(() => Text(
              'Jumlah Item: ${controller.jumlahItem}',
              style: TextStyle(fontSize: 16),
            )),
            Obx(() => Text(
              'Total: ${rupiah(controller.total)}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.kosongkan,
              child: Text('Kosongkan Keranjang'),
            ),
          ],
        ),
      ),
    );
  }
}