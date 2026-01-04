import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';
import '../models/tingkat_kesulitan.dart';
import 'kuis.dart'; // Langsung ke layar main

class HalamanGame extends StatelessWidget {
  const HalamanGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(Icons.timer, size: 80, color: Colors.blue),
          const SizedBox(height: 10),
          const Text(
            "Mode Arcade",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Waktu: 60 Detik\nSalah = Kalah\nJawab Cepat = Bonus!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          const SizedBox(height: 40),

          // Tombol MUDAH
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              // Panggil fungsi baru: mulaiGame
              context.read<KuisProvider>().mulaiGame(TingkatKesulitan.mudah);

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Kuis()),
              );
            },
            child: const Text("Mudah", style: TextStyle(color: Colors.white)),
          ),

          const SizedBox(height: 10),

          // Tombol SEDANG
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            onPressed: () {
              context.read<KuisProvider>().mulaiGame(TingkatKesulitan.sedang);

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Kuis()),
              );
            },
            child: const Text("Sedang", style: TextStyle(color: Colors.white)),
          ),

          const SizedBox(height: 10),

          // Tombol SULIT
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<KuisProvider>().mulaiGame(TingkatKesulitan.sulit);

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Kuis()),
              );
            },
            child: const Text("Sulit", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}