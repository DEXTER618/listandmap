import 'package:flutter/material.dart';
import 'package:listandmap/LKPD_LIST/blj_pg.dart';

class ZMenu extends StatelessWidget {
  ZMenu({super.key});

  final List<Map<String, dynamic>> menu = [
    {'title': 'Belanja Page (Blj)', 'page': BljPg()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Menu Utama (X)')),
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
