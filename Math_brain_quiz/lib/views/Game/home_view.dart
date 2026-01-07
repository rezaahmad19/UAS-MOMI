import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../leaderboard/rank_view.dart'; // Import Peringkat
import '../profile/profile_view.dart';   // Import Profil
import 'play_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0; // Index Tab yang aktif

  // Daftar Halaman
  final List<Widget> _pages = [
    const GameTab(),    // Halaman 0: Game
    const RankView(),   // Halaman 1: Peringkat (Baru)
    ProfileView(),      // Halaman 2: Profil (Baru)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index], // Tampilkan halaman sesuai index
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: const Color(0xFF00AEEF),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: false,
        onTap: (val) => setState(() => _index = val),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.gamepad), label: "Game"),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "Peringkat"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}

// --- WIDGET TAB GAME (Dipisah agar rapi) ---
class GameTab extends StatelessWidget {
  const GameTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 240,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFF00AEEF),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.psychology, size: 80, color: Colors.white),
              const SizedBox(height: 10),
              Text("Math Brain Quiz", style: GoogleFonts.poppins(fontSize: 26, color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Tombol Level
        _levelCard("Mudah", Colors.green, Icons.exposure_plus_1, "Penjumlahan"),
        _levelCard("Sedang", Colors.pinkAccent, Icons.close, "Perkalian"),
        _levelCard("Sulit", Colors.orange, Icons.warning_amber_rounded, "Semua Operasi (+ - x :)"),
      ],
    );
  }

  Widget _levelCard(String title, Color color, IconData icon, String subtitle) {
    return GestureDetector(
      onTap: () => Get.to(() => PlayView(level: title)),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 40),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 14, color: Colors.white70)),
              ],
            )
          ],
        ),
      ),
    );
  }
}