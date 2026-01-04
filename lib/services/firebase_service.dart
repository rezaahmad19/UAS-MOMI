import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  // Referensi ke koleksi 'users'
  static final CollectionReference _userRef =
  FirebaseFirestore.instance.collection('users');

  // 1. CEK & DAFTAR USER BARU
  static Future<void> inisialisasiUser(String nama) async {
    final doc = _userRef.doc(nama);
    final snapshot = await doc.get();

    // Jika user belum ada, buat data baru (Start from 0)
    if (!snapshot.exists) {
      await doc.set({
        'nama': nama,
        'high_score': 0,    // Skor tertinggi dalam 1x main
        'total_skor': 0,    // Akumulasi semua skor (EXP)
        'last_played': FieldValue.serverTimestamp(),
      });
    }
  }

  // 2. SIMPAN SKOR (Logika Cerdas)
  static Future<void> simpanSkorArcade(String nama, int skorBaru) async {
    final doc = _userRef.doc(nama);

    // Gunakan Transaction agar data aman saat koneksi lambat
    await FirebaseFirestore.instance.runTransaction((transaction) async {
      final snapshot = await transaction.get(doc);

      if (!snapshot.exists) return; // Safety check

      final data = snapshot.data() as Map<String, dynamic>;
      final int currentHighScore = data['high_score'] ?? 0;
      final int currentTotal = data['total_skor'] ?? 0;

      // Update data
      transaction.update(doc, {
        // Cek apakah skor baru mengalahkan High Score lama?
        'high_score': (skorBaru > currentHighScore) ? skorBaru : currentHighScore,

        // Tambahkan ke total akumulasi
        'total_skor': currentTotal + skorBaru,

        // Update waktu main
        'last_played': FieldValue.serverTimestamp(),
      });
    });
  }

  // 3. AMBIL LEADERBOARD (Top 20 High Score)
  static Future<List<Map<String, dynamic>>> ambilLeaderboard() async {
    // Kita urutkan berdasarkan 'high_score' (siapa paling jago sekali main)
    final query = await _userRef
        .orderBy('high_score', descending: true)
        .limit(20)
        .get();

    return query.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
  }
}
