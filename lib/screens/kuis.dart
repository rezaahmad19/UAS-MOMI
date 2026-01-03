import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';

class Kuis extends StatelessWidget {
  const Kuis({super.key});

  @override
  Widget build(BuildContext context) {
    final kuis = context.watch<KuisProvider>();
    final soal = kuis.soalAktif;

    if (kuis.selesai) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        kuis.simpanPeringkat();
      });

      return Scaffold(
        appBar: AppBar(title: const Text('Selesai')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Skor: ${kuis.skor}', style: const TextStyle(fontSize: 32)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Kembali ke Dashboard'),
              ),
            ],
          ),
        ),
      );
    }

    if (soal == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text('Level ${kuis.level}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(soal.teksSoal, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ...soal.opsiJawaban.map((opsi) {
              return ElevatedButton(
                onPressed: () => kuis.jawabSoal(opsi),
                child: Text(opsi.toString()),
              );
            }),
          ],
        ),
      ),
    );
  }
}
