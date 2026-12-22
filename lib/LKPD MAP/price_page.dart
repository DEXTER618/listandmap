import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'price_controller.dart';

class PricePage extends StatelessWidget {
  PricePage({super.key});

  final PriceController controller = Get.put(PriceController());

  String rupiah(int angka) => 'Rp ${angka.toString()}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Harga Barang')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: controller.itemPrices.length,
              itemBuilder: (context, index) {
                final nama = controller.itemPrices.keys.elementAt(index);
                final harga = controller.itemPrices[nama] ?? 0;

                return ListTile(
                  title: Text(nama),
                  subtitle: Text(rupiah(harga)),
                );
              },
            )),
          ),
          Obx(() => Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Total Harga: ${rupiah(controller.totalPrice)}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          )),
        ],
      ),
    );
  }
}