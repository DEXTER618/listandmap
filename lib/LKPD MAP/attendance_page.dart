import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'attendance_controller.dart';

class AttendancePage extends StatelessWidget {
  AttendancePage({super.key});

  final a = Get.put(AttendanceController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Absensi Siswa')),
      body: Column(
        children: [
          Obx(() => Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Jumlah Hadir: ${a.jumlahHadir}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          )),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: a.attendance.length,
              itemBuilder: (context, index) {
                final nama = a.attendance.keys.elementAt(index);
                final status = a.attendance[nama];

                return ListTile(
                  title: Text(nama),
                  subtitle: Text('Status: $status'),
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}