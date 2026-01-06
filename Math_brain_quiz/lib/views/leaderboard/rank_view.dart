import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RankView extends StatelessWidget {
  const RankView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header Biru
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 30),
            decoration: const BoxDecoration(
              color: Color(0xFF00AEEF), // Biru Utama
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
            child: Text(
              "Skor Tertinggi",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),

          // List Peringkat dari Firebase
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .orderBy('high_score', descending: true) // Urutkan skor terbesar
                  .limit(10) // Ambil 10 besar saja
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

                var documents = snapshot.data!.docs;

                return ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: documents.length,
                  itemBuilder: (context, index) {
                    var data = documents[index].data() as Map<String, dynamic>;
                    int rank = index + 1;

                    // Tentukan Warna Piala (Emas, Perak, Perunggu, atau Biasa)
                    Color trophyColor;
                    if (rank == 1) trophyColor = Colors.amber; // Emas
                    else if (rank == 2) trophyColor = Colors.grey; // Perak
                    else if (rank == 3) trophyColor = Colors.brown; // Perunggu
                    else trophyColor = Colors.blueGrey;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey[200], // Background Abu seperti desain
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 3))],
                      ),
                      child: Row(
                        children: [
                          // Nomor Peringkat
                          Text("$rank", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(width: 15),

                          // Avatar Bulat
                          const CircleAvatar(backgroundColor: Colors.grey, radius: 25, child: Icon(Icons.person, color: Colors.white)),
                          const SizedBox(width: 15),

                          // Nama & Skor
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(data['username'] ?? 'Player', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                                Row(
                                  children: [
                                    const Icon(Icons.videogame_asset, size: 16, color: Colors.grey),
                                    const SizedBox(width: 5),
                                    Text("${data['high_score'] ?? 0}", style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700])),
                                  ],
                                )
                              ],
                            ),
                          ),

                          // Ikon Piala
                          Icon(Icons.emoji_events, color: trophyColor, size: 35),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}