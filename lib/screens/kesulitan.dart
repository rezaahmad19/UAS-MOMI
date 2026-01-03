import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';
import '../models/tingkat_kesulitan.dart';
import 'halaman_level.dart';

class Kesulitan extends StatelessWidget {
  const Kesulitan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Kesulitan')),
      body: Column(
        children: TingkatKesulitan.values.map((k) {
          return ElevatedButton(
            onPressed: () {
              context.read<KuisProvider>().pilihKesulitan(k);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HalamanLevel()),
              );
            },
            child: Text(k.name.toUpperCase()),
          );
        }).toList(),
      ),
    );
  }
}
