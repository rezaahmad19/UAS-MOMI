class Soal {
  // 1. Teks Pertanyaan (Misal: "10 + 5 = ?")
  final String teksSoal;

  // 2. Daftar Pilihan Jawaban (Misal: [10, 15, 12, 20])
  final List<int> opsiJawaban;

  // 3. Kunci Jawaban yang Benar (Misal: 15)
  // Ini yang tadi kurang, makanya error "Too many arguments"
  final int kunciJawaban;

  // Constructor: Wajib diisi 3 data ini saat membuat soal
  Soal(this.teksSoal, this.opsiJawaban, this.kunciJawaban);

  // Fungsi untuk mengecek jawaban user
  bool cekJawaban(int jawabanUser) {
    return jawabanUser == kunciJawaban;
  }
}