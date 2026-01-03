import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';

class HalamanProfil extends StatelessWidget {
  const HalamanProfil({super.key});

  @override
  Widget build(BuildContext context) {
    final kuis = context.watch<KuisProvider>();
    final pengguna = kuis.pengguna;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.person, size: 80),
          const SizedBox(height: 16),

          Text(
            pengguna?.nama ?? '',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          Text(
            'Skor Terakhir: ${kuis.skorTerakhir}',
            style: const TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 8),

          Text(
            'Total Skor: ${kuis.totalSkor}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          ElevatedButton.icon(
            onPressed: () {
              context.read<KuisProvider>().logout();
            },
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
