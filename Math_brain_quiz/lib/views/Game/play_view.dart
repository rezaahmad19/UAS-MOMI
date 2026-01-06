import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/game_controller.dart';

class PlayView extends StatelessWidget {
  final String level;
  final GameController c = Get.put(GameController()); // Inject Controller

  PlayView({super.key, required this.level}) {
    c.startGame(level); // Mulai game saat halaman dibuka
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Obx(() => Column(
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
                    Row(children: [
                      const Icon(Icons.timer, color: Colors.redAccent, size: 28),
                      const SizedBox(width: 5),
                      Text("00:${c.timeLeft.value.toString().padLeft(2, '0')}", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20))
                    ]),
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
          // SOAL
          Text(
            c.currentQuestion.value,
            style: GoogleFonts.poppins(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const Spacer(),

          // GRID JAWABAN (4 KOTAK)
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
                // Warna tombol berbeda tiap posisi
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
      )),
    );
  }
}