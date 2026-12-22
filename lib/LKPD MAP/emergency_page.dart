import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'emergency_controller.dart';

class EmergencyPage extends StatelessWidget {
  EmergencyPage({super.key});

  final M = Get.put(EmergencyController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kontak Darurat')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: M.importContacts,
              child: Text('Import Kontak'),
            ),
            SizedBox(height: 10),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: M.emergencyContacts.length,
                itemBuilder: (context, index) {
                  final nama =
                  M.emergencyContacts.keys.elementAt(index);
                  final nomor = M.emergencyContacts[nama];

                  return ListTile(
                    leading: Icon(Icons.contact_phone),
                    title: Text(nama),
                    subtitle: Text(nomor ?? ''),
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