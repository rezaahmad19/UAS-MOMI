import 'dart:math';
import 'soal.dart';
import 'tingkat_kesulitan.dart';

class SoalMatematika extends Soal {
  final int jawabanBenar;

  SoalMatematika(String teksSoal, List<int> opsiJawaban, this.jawabanBenar)
    : super(teksSoal, opsiJawaban);

  factory SoalMatematika.generate({TingkatKesulitan? kesulitan}) {
    final rand = Random();

    int a = rand.nextInt(10) + 1;
    int b = rand.nextInt(10) + 1;
    int c = rand.nextInt(10) + 1;

    int benar = 0;
    String teksSoal = '';

    if (kesulitan == TingkatKesulitan.sulit) {
      const ops = ['+', '-', '×'];
      final op1 = ops[rand.nextInt(3)];
      final op2 = ops[rand.nextInt(3)];

      int hasilSementara;

      // operasi pertama
      switch (op1) {
        case '+':
          hasilSementara = a + b;
          break;
        case '-':
          hasilSementara = a - b;
          break;
        default:
          hasilSementara = a * b;
      }

      // operasi kedua
      switch (op2) {
        case '+':
          benar = hasilSementara + c;
          break;
        case '-':
          benar = hasilSementara - c;
          break;
        default:
          benar = hasilSementara * c;
      }

      teksSoal = '$a $op1 $b $op2 $c = ?';
    } else {
      // kode kamu yang lama (mudah & sedang)
      int a = rand.nextInt(10) + 1;
      int b = rand.nextInt(10) + 1;
      String operasi = '+';

      if (kesulitan == TingkatKesulitan.mudah) {
        operasi = rand.nextBool() ? '+' : '-';
      } else {
        operasi = rand.nextBool() ? '×' : '÷';
      }

      switch (operasi) {
        case '+':
          benar = a + b;
          break;
        case '-':
          benar = a - b;
          break;
        case '×':
          benar = a * b;
          break;
        case '÷':
          a = a * b;
          benar = a ~/ b;
          break;
      }

      teksSoal = '$a $operasi $b = ?';
    }

    List<int> opsi = {
      benar,
      benar + rand.nextInt(5) + 1,
      benar - rand.nextInt(5) - 1,
      benar + rand.nextInt(10) + 2,
    }.toList()..shuffle();

    return SoalMatematika(teksSoal, opsi, benar);
  }

  @override
  bool cekJawaban(int jawaban) => jawaban == jawabanBenar;
}
