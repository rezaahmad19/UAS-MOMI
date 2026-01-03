import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';
import '../models/tingkat_kesulitan.dart';
import 'halaman_level.dart';

class HalamanGame extends StatelessWidget {
  const HalamanGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton(
            onPressed: () {
              context.read<KuisProvider>().pilihKesulitan(
                TingkatKesulitan.mudah,
              );

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HalamanLevel()),
              );
            },
            child: const Text('Mudah'),
          ),

          ElevatedButton(
            onPressed: () {
              context.read<KuisProvider>().pilihKesulitan(
                TingkatKesulitan.sedang,
              );

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HalamanLevel()),
              );
            },
            child: const Text('Sedang'),
          ),

          ElevatedButton(
            onPressed: () {
              context.read<KuisProvider>().pilihKesulitan(
                TingkatKesulitan.sulit,
              );

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HalamanLevel()),
              );
            },
            child: const Text('Sulit'),
          ),
        ],
      ),
    );
  }
}
