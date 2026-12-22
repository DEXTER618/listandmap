import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'filter_controller.dart';

class FilterPage extends StatelessWidget {
  FilterPage({super.key});

  final T = Get.put(FilterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Filter Aktif')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: T.activeFilters.entries.map((entry) {
                return Chip(
                  label: Text('${entry.key}: ${entry.value}'),
                );
              }).toList(),
            )),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: T.clearFilters,
              child: Text('Reset Filter'),
            ),
          ],
        ),
      ),
    );
  }
}