import 'dart:math';

// [ABSTRACTION]
abstract class MathLevel {
  String get name;
  String generateQuestion();
  int get correctAnswer;
  List<int> generateOptions();

  // -- ATURAN BARU --
  int get baseScore;          // Poin dasar
  int get gameDuration;       // Durasi timer (detik)
  int get bonusThreshold;     // Batas waktu untuk dapat bonus (detik)
  int get bonusScore;         // Poin tambahan jika cepat
}

// [LEVEL 1: MUDAH]
class EasyLevel extends MathLevel {
  int _result = 0;

  @override String get name => "Mudah";
  @override int get baseScore => 20;        // 20 Poin
  @override int get gameDuration => 30;     // 30 Detik
  @override int get bonusThreshold => 3;    // Bonus jika < 3 detik
  @override int get bonusScore => 10;       // Bonus +10

  @override
  int get correctAnswer => _result;

  @override
  String generateQuestion() {
    Random rng = Random();
    int a = rng.nextInt(20) + 1;
    int b = rng.nextInt(20) + 1;
    _result = a + b;
    return "$a + $b";
  }

  @override
  List<int> generateOptions() => _createOptions(correctAnswer, 5);
}

// [LEVEL 2: SEDANG]
class MediumLevel extends MathLevel {
  int _result = 0;

  @override String get name => "Sedang";
  @override int get baseScore => 40;        // 40 Poin
  @override int get gameDuration => 50;     // 50 Detik
  @override int get bonusThreshold => 3;    // Bonus jika < 3 detik
  @override int get bonusScore => 20;       // Bonus +20

  @override
  int get correctAnswer => _result;

  @override
  String generateQuestion() {
    Random rng = Random();
    int type = rng.nextInt(3);
    int a = rng.nextInt(20) + 5;
    int b = rng.nextInt(10) + 2;

    if (type == 0) {
      _result = a + b; return "$a + $b";
    } else if (type == 1) {
      if (a < b) { int t = a; a = b; b = t; }
      _result = a - b; return "$a - $b";
    } else {
      _result = a * b; return "$a x $b";
    }
  }

  @override
  List<int> generateOptions() => _createOptions(correctAnswer, 10);
}

// [LEVEL 3: SULIT]
class HardLevel extends MathLevel {
  int _result = 0;
  String _question = "";

  @override String get name => "Sulit";
  @override int get baseScore => 60;        // 60 Poin
  @override int get gameDuration => 120;    // 2 Menit (120 Detik)
  @override int get bonusThreshold => 6;    // Bonus jika < 6 detik
  @override int get bonusScore => 30;       // Bonus +30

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
    if (fake >= 0) opts.add(fake);
  }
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