import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'stock_controller.dart';

class StockPage extends StatelessWidget {
  StockPage({super.key});

  final con = Get.put(StockController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stok Barang')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: con.namaController,
              decoration: InputDecoration(labelText: 'Nama Barang'),
            ),
            TextField(
              controller: con.jumlahController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Jumlah Stok'),
            ),
            ElevatedButton(
              onPressed: () {
                final nama = con.namaController.text.trim();
                final jumlah = int.tryParse(con.jumlahController.text);

                if (nama.isNotEmpty && jumlah != null) {
                  con.updateStock(nama, jumlah);
                  con.namaController.clear();
                  con.jumlahController.clear();
                }
              },
              child: Text('Update Stok'),
            ),
            Divider(),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: con.stockMap.length,
                itemBuilder: (context, index) {
                  final nama = con.stockMap.keys.elementAt(index);
                  return ListTile(
                    title: Text(nama),
                    subtitle: Text(
                      'Stok: ${con.stockMap[nama]}',
                    ),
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
