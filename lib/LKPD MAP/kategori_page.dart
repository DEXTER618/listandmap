import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'kategori_controller.dart';

class KategoriPage extends StatelessWidget {
  KategoriPage({super.key});

  final controllerx = Get.put(KategoriController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Kategori')),
      body: Obx(() => ListView.builder(
        itemCount: controllerx.kategori.length,
        itemBuilder: (context, index) {
          final key = controllerx.kategori.keys.elementAt(index);
          final value = controllerx.kategori[key];

          return ListTile(
            title: Text(key),
            subtitle: Text(value ?? ''),
          );
        },
      )),
    );
  }
}