import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:listandmap/LIST/controllerlist.dart';

class viewlis extends StatelessWidget {
  viewlis({super.key});

  @override
  Widget build(BuildContext context) {
    final lv = Get.put(Controllerlist());
    return Scaffold(
      appBar: AppBar(
        title: Text("List dan Listview"),
      ),
      body: Column(
        children: [
          ListView.builder(
            shrinkWrap: true,
            itemCount: lv.buah.length,
            itemBuilder: (context, i) {
              return ListTile(
                leading: Text((i+1).toString()),
                title: Text(lv.buah[i]),
              );
            },
          )
        ],
      ),
    );
  }
}
