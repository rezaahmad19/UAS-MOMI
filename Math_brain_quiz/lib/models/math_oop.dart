import 'dart:math';

// [ABSTRACTION]
abstract class MathLevel {
  String get name;
  String generateQuestion();
  int get correctAnswer;
  List<int> generateOptions();
}

// [INHERITANCE] - Level Mudah
class EasyLevel extends MathLevel {
  int _a = 0;
  int _b = 0;

  @override
  String get name => "Mudah";

  @override
  String generateQuestion() {
    _a = Random().nextInt(20) + 1;
    _b = Random().nextInt(20) + 1;
    return "$_a + $_b";
  }

  @override
  int get correctAnswer => _a + _b;

  @override
  List<int> generateOptions() {
    Set<int> opts = {correctAnswer};
    while (opts.length < 4) {
      opts.add(correctAnswer + (Random().nextInt(10) - 5));
    }
    List<int> list = opts.toList();
    list.shuffle();
    return list;
  }
}

// [INHERITANCE] - Level Sedang
class MediumLevel extends MathLevel {
  int _a = 0;
  int _b = 0;

  @override
  String get name => "Sedang";

  @override
  String generateQuestion() {
    _a = Random().nextInt(10) + 2;
    _b = Random().nextInt(10) + 2;
    return "$_a x $_b";
  }

  @override
  int get correctAnswer => _a * _b;

  @override
  List<int> generateOptions() {
    Set<int> opts = {correctAnswer};
    while (opts.length < 4) {
      opts.add(correctAnswer + (Random().nextInt(20) - 10));
    }
    List<int> list = opts.toList();
    list.shuffle();
    return list;
  }
}

// [POLYMORPHISM FACTORY]
class LevelFactory {
  static MathLevel getLevel(String type) {
    switch (type) {
      case 'Mudah': return EasyLevel();
      case 'Sedang': return MediumLevel();
      default: return EasyLevel();
    }
  }
}