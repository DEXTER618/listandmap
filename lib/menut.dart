import 'package:flutter/material.dart';
import 'package:listandmap/LIST/viewlist.dart';
import 'package:listandmap/MAP/viewmap.dart';
import 'package:listandmap/RxMap/Rxmap.dart';
import 'package:listandmap/TODO/viewtodo.dart';
import 'package:listandmap/LKPD_LIST/list_lkpd_page.dart';
import 'package:listandmap/LKPD MAP/map_lkpd_page.dart';
import 'package:listandmap/LKPD_MODEL/model_lkpd_page.dart';
import 'package:listandmap/LKPD_LIST/belanja_page.dart';

class Menut extends StatelessWidget {
  Menut({super.key});

  final List<Map<String, dynamic>> menu = [
    {'title': 'Belanja Page', 'page': BelanjaPage()},
    {'title': 'Soal 1 (Map)', 'page': viewmap()},
    {'title': 'Soal 2 (List)', 'page': viewlis()},
    {'title': 'Soal 3 (RxMap)', 'page': RxmapView()},
    {'title': 'Soal 4 (Todo)', 'page': viewtodo()},
    {'title': 'LKPD List', 'page': ListLkpdPage()},
    {'title': 'LKPD Map', 'page': MapLkpdPage()},
    {'title': 'LKPD Model (Soal 1-10)', 'page': ModelLkpdPage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Menu Utama')),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(menu[i]['title']),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => menu[i]['page']),
              );
            },
          );
        },
      ),
    );
  }
}
