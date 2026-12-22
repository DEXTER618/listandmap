import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:listandmap/mn.dart';
import 'package:listandmap/LKPD_LIST/blj_pg.dart';

void main () {
  runApp(soalhayu());
}

class soalhayu extends StatelessWidget {
  soalhayu({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "List and map",
      debugShowCheckedModeBanner: false,
      home: ZMenu(),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      getPages: [
        GetPage(
          name: "/belanja",
          page: () => BljPg(),
        ),
      ],
    );
  }
}
