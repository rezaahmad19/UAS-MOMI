import 'dart:math';

// [ABSTRACTION]
abstract class MathLevel {
  String get name;
  String generateQuestion();
  int get correctAnswer;
  List<int> generateOptions();

  // -- ATURAN GAME --
  int get baseScore;
  int get gameDuration;
  int get bonusThreshold;
  int get bonusScore;
}

// [LEVEL 1: MUDAH] - Penjumlahan & Pengurangan
class EasyLevel extends MathLevel {
  int _result = 0;

  @override String get name => "Mudah";
  @override int get baseScore => 20;
  @override int get gameDuration => 30;     // 30 Detik
  @override int get bonusThreshold => 3;
  @override int get bonusScore => 10;

  @override
  int get correctAnswer => _result;

  @override
  String generateQuestion() {
    Random rng = Random();
    int type = rng.nextInt(2); // 0: Tambah, 1: Kurang
    int a = rng.nextInt(20) + 1; // Angka 1-20
    int b = rng.nextInt(20) + 1;

    if (type == 0) {
      // PENJUMLAHAN
      _result = a + b;
      return "$a + $b";
    } else {
      // PENGURANGAN
      // Pastikan a > b agar tidak minus (karena level mudah)
      if (a < b) { int temp = a; a = b; b = temp; }
      _result = a - b;
      return "$a - $b";
    }
  }

  @override
  List<int> generateOptions() => _createOptions(correctAnswer, 5);
}

// [LEVEL 2: SEDANG] - Perkalian & Pembagian
class MediumLevel extends MathLevel {
  int _result = 0;

  @override String get name => "Sedang";
  @override int get baseScore => 40;
  @override int get gameDuration => 50;     // 50 Detik
  @override int get bonusThreshold => 3;
  @override int get bonusScore => 20;

  @override
  int get correctAnswer => _result;

  @override
  String generateQuestion() {
    Random rng = Random();
    int type = rng.nextInt(2); // 0: Kali, 1: Bagi

    if (type == 0) {
      // PERKALIAN
      int a = rng.nextInt(12) + 2; // 2-13
      int b = rng.nextInt(10) + 2;
      _result = a * b;
      return "$a x $b";
    } else {
      // PEMBAGIAN
      // Trik: Tentukan jawabannya dulu agar hasil pembagian bulat
      int answer = rng.nextInt(10) + 2; // Jawaban (2-11)
      int divider = rng.nextInt(10) + 2; // Pembagi (2-11)
      int total = answer * divider;      // Angka yang dibagi

      _result = answer;
      return "$total : $divider";
    }
  }

  @override
  List<int> generateOptions() => _createOptions(correctAnswer, 10);
}

// [LEVEL 3: SULIT] - Combo 3 Operasi (Tetap seperti sebelumnya)
class HardLevel extends MathLevel {
  int _result = 0;
  String _question = "";

  @override String get name => "Sulit";
  @override int get baseScore => 60;
  @override int get gameDuration => 120;    // 2 Menit
  @override int get bonusThreshold => 6;
  @override int get bonusScore => 30;

  @override
  int get correctAnswer => _result;

  @override
  String generateQuestion() {
    Random rng = Random();
    int a = rng.nextInt(10) + 2; int b = rng.nextInt(10) + 2;
    int c = rng.nextInt(10) + 2; int d = rng.nextInt(10) + 2;
    int pattern = rng.nextInt(4);

    switch (pattern) {
      case 0: _question = "$a + $b x $c - $d"; _result = a + (b * c) - d; break;
      case 1: _question = "$a x $b - $c + $d"; _result = (a * b) - c + d; break;
      case 2:
        if (a + b < c) { int t = a; a = c; c = t; }
        _question = "$a + $b - $c + $d"; _result = a + b - c + d; break;
      case 3: _question = "$a x $b + $c x $d"; _result = (a * b) + (c * d); break;
    }
    return _question;
  }

  @override
  List<int> generateOptions() => _createOptions(correctAnswer, 15);
}

// --- HELPER FUNCTION ---
List<int> _createOptions(int correct, int range) {
  Set<int> opts = {correct};
  Random rng = Random();
  int attempts = 0;

  while (opts.length < 4 && attempts < 50) {
    attempts++;
    int fake = correct + (rng.nextInt(range * 2) - range);
    // Pastikan tidak negatif untuk semua level agar konsisten
    if (fake >= 0) opts.add(fake);
  }

  // Fallback jika gagal generate unik
  while (opts.length < 4) opts.add(correct + opts.length + 1);

  List<int> list = opts.toList();
  list.shuffle();
  return list;
}

// [FACTORY]
class LevelFactory {
  static MathLevel getLevel(String type) {
    switch (type) {
      case 'Mudah': return EasyLevel();
      case 'Sedang': return MediumLevel();
      case 'Sulit': return HardLevel();
      default: return EasyLevel();
    }
  }
}