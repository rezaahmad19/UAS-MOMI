import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';
import '../models/tingkat_kesulitan.dart';
import 'kuis.dart';

class HalamanLevel extends StatelessWidget {
  const HalamanLevel({super.key});

  @override
  Widget build(BuildContext context) {
    final kuis = context.watch<KuisProvider>();
    final kesulitan = kuis.kesulitan;

    // jumlah level per kesulitan
    int jumlahLevel = 15;
    String judul = 'Pilih Level';

    if (kesulitan == TingkatKesulitan.mudah) {
      jumlahLevel = 15;
      judul = 'Level Mudah';
    } else if (kesulitan == TingkatKesulitan.sedang) {
      jumlahLevel = 15;
      judul = 'Level Sedang';
    } else if (kesulitan == TingkatKesulitan.sulit) {
      jumlahLevel = 15;
      judul = 'Level Sulit';
    }

    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: jumlahLevel,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final level = index + 1;
          final terkunci = level > kuis.levelTerbuka;

          return ElevatedButton(
            onPressed: terkunci
                ? null
                : () {
                    kuis.mulaiLevel(level);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const Kuis()),
                    );
                  },
            child: Text('Level $level'),
          );
        },
      ),
    );
  }
}
