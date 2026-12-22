import 'package:flutter/material.dart';
import 'soal1_recipe_page.dart';
import 'soal2_task_page.dart';
import 'soal3_user_page.dart';
import 'soal4_cart_page.dart';
import 'soal5_student_page.dart';
import 'soal6_order_page.dart';
import 'soal7_medicine_page.dart';
import 'soal8_history_page.dart';
import 'soal9_feedback_page.dart';
import 'soal10_news_page.dart';

class ModelLkpdPage extends StatelessWidget {
  ModelLkpdPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> soalList = [
      {'title': 'Soal 1: Katalog Resep Makanan (Grid)', 'page': Soal1RecipePage()},
      {'title': 'Soal 2: Tambah Tugas (To-Do List)', 'page': Soal2TaskPage()},
      {'title': 'Soal 3: Profil Pengguna (Rx<UserModel>)', 'page': Soal3UserPage()},
      {'title': 'Soal 4: Hapus Keranjang Berdasarkan ID', 'page': Soal4CartPage()},
      {'title': 'Soal 5: Kelulusan Siswa (Getter Lulus)', 'page': Soal5StudentPage()},
      {'title': 'Soal 6: Akumulasi Total Harga Kasir', 'page': Soal6OrderPage()},
      {'title': 'Soal 7: Toggle Checklist Pengingat Obat', 'page': Soal7MedicinePage()},
      {'title': 'Soal 8: Bersihkan Riwayat (Clear All)', 'page': Soal8HistoryPage()},
      {'title': 'Soal 9: Rata-Rata Rating Pengguna', 'page': Soal9FeedbackPage()},
      {'title': 'Soal 10: Batch Add Berita (addAll)', 'page': Soal10NewsPage()},
    ];

    return Scaffold(
      appBar: AppBar(title: Text('LKPD GetX Model')),
      body: ListView.builder(
        itemCount: soalList.length,
        itemBuilder: (context, index) {
          final soal = soalList[index];
          return ListTile(
            title: Text(soal['title']),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => soal['page']),
              );
            },
          );
        },
      ),
    );
  }
}
