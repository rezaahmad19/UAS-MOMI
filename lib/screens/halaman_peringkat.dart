import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';

class HalamanPeringkat extends StatelessWidget {
  const HalamanPeringkat({super.key});

  @override
  Widget build(BuildContext context) {
    final kuis = context.watch<KuisProvider>();

    // salin list agar tidak merusak state provider
    final peringkat = List.of(kuis.daftarPeringkat)
      ..sort((a, b) => b.skor.compareTo(a.skor));

    // ambil maksimal 20
    final top20 = peringkat.take(20).toList();

    if (top20.isEmpty) {
      return const Center(child: Text('Belum ada peringkat'));
    }

    return ListView.builder(
      itemCount: top20.length,
      itemBuilder: (context, index) {
        final p = top20[index];

        return ListTile(
          leading: CircleAvatar(child: Text('${index + 1}')),
          title: Text(
            p.nama,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          trailing: Text('${p.skor}', style: const TextStyle(fontSize: 16)),
        );
      },
    );
  }
}
