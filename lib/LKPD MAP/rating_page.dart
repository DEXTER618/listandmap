import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'rating_controller.dart';

class RatingPage extends StatelessWidget {
  RatingPage({super.key});

  final controllerz = Get.put(RatingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rating Pengguna')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controllerz.usernameController,
              decoration: InputDecoration(
                labelText: 'Username',
              ),
            ),
            SizedBox(height: 15),
            Obx(() => Column(
              children: [
                Text('Rating: ${controllerz.rating.value}'),
                Slider(
                  value: controllerz.rating.value.toDouble(),
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: controllerz.rating.value.toString(),
                  onChanged: (value) {
                    controllerz.rating.value = value.round();
                  },
                ),
              ],
            )),
            ElevatedButton(
              onPressed: () {
                final username = controllerz.usernameController.text.trim();

                if (username.isNotEmpty) {
                  controllerz.updateRating(username, controllerz.rating.value);
                  controllerz.usernameController.clear();
                }
              },
              child: Text('Simpan Rating'),
            ),
            Divider(),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controllerz.userRatings.length,
                itemBuilder: (context, index) {
                  final nama = controllerz.userRatings.keys.elementAt(index);
                  final nilai = controllerz.userRatings[nama];

                  return ListTile(
                    title: Text(nama),
                    subtitle: Text('Rating: $nilai / 5'),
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
