import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kuis_provider.dart';

class Kuis extends StatelessWidget {
  const Kuis({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<KuisProvider>(
      builder: (context, kuis, child) {

        // 1. TAMPILAN JIKA GAME OVER
        if (kuis.isGameOver) {
          return Scaffold(
            backgroundColor: Colors.red.shade50,
            appBar: AppBar(title: const Text('Permainan Selesai'), automaticallyImplyLeading: false),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.close, size: 80, color: Colors.red),
                  const SizedBox(height: 20),
                  const Text('Game Over!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red)),

                  const SizedBox(height: 30),
                  const Text('Skor Akhir Kamu', style: TextStyle(fontSize: 18)),
                  Text('${kuis.skor}', style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Kembali ke Dashboard
                    },
                    child: const Text('Kembali ke Dashboard'),
                  )
                ],
              ),
            ),
          );
        }

        final soal = kuis.soalAktif;
        if (soal == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

        Color warnaTimer = kuis.sisaWaktu > 10 ? Colors.blue : Colors.red;

        // 2. TAMPILAN GAMEPLAY (RESPONSIVE)
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.timer, color: warnaTimer),
                    const SizedBox(width: 5),
                    Text('${kuis.sisaWaktu}s', style: TextStyle(color: warnaTimer, fontWeight: FontWeight.bold)),
                  ],
                ),
                Text('Skor: ${kuis.skor}'),
              ],
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                // BAGIAN 1: SOAL
                Expanded(
                  flex: 4, // 40% Layar
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                    ),
                    child: Text(
                      soal.teksSoal,
                      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // BAGIAN 2: JAWABAN (4 TOMBOL)
                Expanded(
                  flex: 6, // 60% Layar
                  child: GridView.count(
                    crossAxisCount: 2, // 2 Kolom (Kiri & Kanan) -> Total 2 Baris = 4 Item

                    // PENTING: Ubah angka ini biar tombolnya lebih pendek (Gepeng)
                    // Semakin besar angka, semakin pendek tombolnya
                    childAspectRatio: 2.2,

                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    children: soal.opsiJawaban.map((jawaban) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        onPressed: () => kuis.jawabSoal(jawaban),
                        child: Text('$jawaban', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}