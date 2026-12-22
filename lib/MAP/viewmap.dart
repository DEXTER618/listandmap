import 'package:flutter/material.dart';
import 'package:listandmap/MAP/controllermap.dart';
import 'package:get/get.dart';
class viewmap extends StatelessWidget {
  viewmap({super.key});

  @override
  Widget build(BuildContext context) {
   final mc=Get.put(Controllermap());
   final entries=mc.stok.entries.toList();
   return Scaffold(
     appBar: AppBar(
       title: Text("Tampil data map"),
     ),
     body: ListView.builder(
       shrinkWrap: true,
       itemCount: mc.stok.length,
       itemBuilder: (context,i) {
         final e=mc.stok.entries.elementAt(i);
         return ListTile(
           title: Text(e.key),
           trailing: Text('${e.value}'),
         );
       },
     ),
   );
  }
}
