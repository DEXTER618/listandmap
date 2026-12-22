import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:listandmap/RxMap/RxmapCon.dart';

class RxmapView extends StatelessWidget {
  RxmapView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(StokController());

    return Scaffold(
      appBar: AppBar(
        title: Text("Reactive Map Stok Buah"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: c.jmlBuah,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan jumlah baru',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: c.stok.length,
                itemBuilder: (context, i) {
                  final entry = c.stok.entries.elementAt(i);
                  return ListTile(
                    title: Text(entry.key),
                    subtitle: Text('Stok: ${entry.value}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => c.ubah(entry.key),
                          icon: Icon(Icons.edit, color: Colors.blue),
                        ),
                        IconButton(
                          onPressed: () => c.hapus(entry.key),
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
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
