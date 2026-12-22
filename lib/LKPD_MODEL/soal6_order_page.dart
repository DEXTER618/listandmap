import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal6_order_controller.dart';

class Soal6OrderPage extends StatelessWidget {
  Soal6OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal6Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 6: Kalkulator Kasir Restoran')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: controller.orders.length,
              itemBuilder: (context, index) {
                final order = controller.orders[index];
                return ListTile(
                  title: Text(order.title),
                  subtitle: Text('Rp ${order.price} x ${order.qty}'),
                  trailing: Text('Rp ${order.price * order.qty}', style: TextStyle(fontWeight: FontWeight.bold)),
                );
              },
            )),
          ),
          Obx(() => Container(
            padding: EdgeInsets.all(20),
            color: Colors.indigo.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total Tagihan:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Rp ${controller.totalPrice}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
