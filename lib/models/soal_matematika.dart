import 'dart:math';
import 'soal.dart';
import 'tingkat_kesulitan.dart';

class SoalMatematika {
  // Fungsi utama untuk generate soal
  static Soal generate({TingkatKesulitan? kesulitan}) {
    switch (kesulitan) {
      case TingkatKesulitan.mudah:
        return _generateMudah();
      case TingkatKesulitan.sedang:
        return _generateSedang();
      case TingkatKesulitan.sulit:
        return _generateSulit();
      default:
        return _generateMudah();
    }
  }

  // === LEVEL 1: MUDAH ===
  // Aturan: 1 Operasi, Hanya Penjumlahan (+)
  static Soal _generateMudah() {
    final r = Random();
    int a = r.nextInt(20) + 1; // Angka 1-20
    int b = r.nextInt(20) + 1;

    int hasilBenar = a + b;
    String teksSoal = "$a + $b = ?";

    return _buatObjekSoal(teksSoal, hasilBenar);
  }

  // === LEVEL 2: SEDANG ===
  // Aturan: 1 Operasi, Campuran (+, -, *)
  static Soal _generateSedang() {
    final r = Random();
    int a = r.nextInt(20) + 1;
    int b = r.nextInt(20) + 1;

    // Pilih operator secara acak (0: +, 1: -, 2: *)
    int jenisOp = r.nextInt(3);
    int hasilBenar = 0;
    String op = "";

    switch (jenisOp) {
      case 0:
        op = "+";
        hasilBenar = a + b;
        break;
      case 1:
      // Pastikan a > b supaya hasilnya tidak negatif (biar tidak terlalu susah)
        if (b > a) { int temp = a; a = b; b = temp; }
        op = "-";
        hasilBenar = a - b;
        break;
      case 2:
      // Angka diperkecil dikit biar perkalian tidak terlalu ribet (1-10)
        a = r.nextInt(10) + 1;
        b = r.nextInt(10) + 1;
        op = "x";
        hasilBenar = a * b;
        break;
    }

    String teksSoal = "$a $op $b = ?";
    return _buatObjekSoal(teksSoal, hasilBenar);
  }

  // === LEVEL 3: SULIT (Logic Canggih) ===
  // Aturan: 3 Operasi Campuran (+, -, x, :)
  static Soal _generateSulit() {
    final r = Random();
    // Kita pakai loop "do-while"
    // Artinya: Generate terus sampai ketemu hasil yang BULAT (bukan pecahan/koma)

    String teksSoalFix = "";
    int hasilBenarFix = 0;
    bool isBulat = false;

    do {
      // 1. Siapkan 4 angka kecil (1-9) biar hitungan tidak meledak ratusan
      List<int> angkas = List.generate(4, (_) => r.nextInt(9) + 1);

      // 2. Siapkan 3 operator acak (+, -, *, /)
      List<String> ops = List.generate(3, (_) {
        const pilihan = ['+', '-', 'x', ':'];
        return pilihan[r.nextInt(pilihan.length)];
      });

      // 3. Susun teks soal
      String teks = "${angkas[0]} ${ops[0]} ${angkas[1]} ${ops[1]} ${angkas[2]} ${ops[2]} ${angkas[3]}";

      // 4. Hitung hasil (Memperhatikan Kabataku / Urutan Operasi)
      double? hasilHitung = _hitungEkspresi(List.from(angkas), List.from(ops));

      // 5. Cek apakah hasilnya Bilangan Bulat (Integer) dan tidak terlalu minus
      if (hasilHitung != null && hasilHitung % 1 == 0 && hasilHitung > -100 && hasilHitung < 100) {
        hasilBenarFix = hasilHitung.toInt();
        teksSoalFix = "$teks = ?";
        isBulat = true;
      }

    } while (!isBulat); // Ulangi kalau hasilnya koma (misal 5 : 2 = 2.5)

    return _buatObjekSoal(teksSoalFix, hasilBenarFix);
  }

  // --- HELPER: LOGIKA PEMBUAT OPSI JAWABAN ---
  static Soal _buatObjekSoal(String teks, int benar) {
    Set<int> opsis = {benar};
    final r = Random();

    // Generate 3 jawaban salah yang mirip-mirip (pengecoh)
    while (opsis.length < 4) {
      int salah = benar + (r.nextInt(11) - 5); // Jawaban +/- 5 dari kunci
      if (salah != benar) {
        opsis.add(salah);
      }
    }

    List<int> opsiList = opsis.toList()..shuffle();
    return Soal(teks, opsiList, benar);
  }

  // --- HELPER: HITUNG EKSPRESI MATEMATIKA (KABATAKU) ---
  // Fungsi ini memastikan Perkalian & Pembagian dihitung duluan sebelum Penjumlahan
  static double? _hitungEkspresi(List<int> angkas, List<String> ops) {
    List<double> nums = angkas.map((e) => e.toDouble()).toList();
    List<String> operators = List.from(ops);

    // TAHAP 1: Kerjakan Kali (x) dan Bagi (:) dulu
    int i = 0;
    while (i < operators.length) {
      if (operators[i] == 'x' || operators[i] == ':') {
        double val1 = nums[i];
        double val2 = nums[i + 1];
        double res = 0;

        if (operators[i] == 'x') res = val1 * val2;
        if (operators[i] == ':') {
          if (val2 == 0) return null; // Cegah bagi 0
          res = val1 / val2;
        }

        // Ganti dua angka tersebut dengan hasil hitungannya
        nums[i] = res;
        nums.removeAt(i + 1);
        operators.removeAt(i);
        // Jangan increment i, karena list bergeser
      } else {
        i++;
      }
    }

    // TAHAP 2: Kerjakan Tambah (+) dan Kurang (-)
    double result = nums[0];
    for (int j = 0; j < operators.length; j++) {
      if (operators[j] == '+') result += nums[j + 1];
      if (operators[j] == '-') result -= nums[j + 1];
    }

    return result;
  }
}