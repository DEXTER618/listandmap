import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'soal3_user_controller.dart';

class Soal3UserPage extends StatelessWidget {
  Soal3UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Soal3Controller());

    return Scaffold(
      appBar: AppBar(title: Text('Soal 3: Profil Pengguna (Rx<UserModel>)')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() => Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    CircleAvatar(radius: 30, child: Icon(Icons.person, size: 30)),
                    SizedBox(height: 8),
                    Text('Nama: ${controller.user.value.name}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Email: ${controller.user.value.email}', style: TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ),
            )),
            SizedBox(height: 24),
            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(labelText: 'Nama Baru', border: OutlineInputBorder()),
            ),
            SizedBox(height: 12),
            TextField(
              controller: controller.emailController,
              decoration: InputDecoration(labelText: 'Email Baru', border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: controller.updateProfile,
              child: Text('Perbarui Profil'),
            ),
          ],
        ),
      ),
    );
  }
}
