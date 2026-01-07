import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/game_controller.dart';

class PlayView extends StatelessWidget {
  final String level;
  // Inject Controller agar bisa diakses
  final GameController c = Get.put(GameController());

  PlayView({super.key, required this.level}) {
    c.startGame(level); // Reset & Mulai game saat halaman dibuka
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Obx(() {
        // --- LOGIKA TIMER (MM:SS) ---
        // Hitung menit (total detik dibagi 60)
        String minutes = (c.timeLeft.value ~/ 60).toString().padLeft(2, '0');
        // Hitung sisa detik (total detik modulus 60)
        String seconds = (c.timeLeft.value % 60).toString().padLeft(2, '0');

        return Column(
          children: [
            // Header Biru Melengkung
            Container(
              height: 260,
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 0),
              decoration: const BoxDecoration(
                color: Color(0xFF00AEEF),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // KIRI: TIMER (Sudah Diperbaiki)
                      Row(children: [
                        const Icon(Icons.timer, color: Colors.redAccent, size: 28),
                        const SizedBox(width: 5),
                        Text(
                            "$minutes:$seconds", // Tampilan MM:SS (Contoh: 02:00)
                            style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)
                        )
                      ]),

                      // KANAN: SKOR
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(20)),
                        child: Row(children: [
                          const Icon(Icons.monetization_on, color: Colors.amber, size: 28),
                          const SizedBox(width: 5),
                          Text("${c.score.value}", style: GoogleFonts.poppins(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 20))
                        ]),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text("Soal ${c.questionNumber}", style: GoogleFonts.poppins(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 50),
                ],
              ),
            ),

            const Spacer(),
            // --- AREA SOAL ---
            Text(
              c.currentQuestion.value,
              style: GoogleFonts.poppins(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const Spacer(),

            // --- GRID JAWABAN (4 KOTAK) ---
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.3,
                ),
                itemCount: c.options.length,
                itemBuilder: (context, index) {
                  List<Color> btnColors = [Colors.purpleAccent, Colors.green, Colors.amber, Colors.pinkAccent];
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: btnColors[index % 4],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 5,
                    ),
                    onPressed: () => c.checkAnswer(c.options[index]),
                    child: Text(
                      "${c.options[index]}",
                      style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
          ],
        );
      }),
    );
  }
}