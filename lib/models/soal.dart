abstract class Soal {
  final String teksSoal;
  final List<int> opsiJawaban;

  Soal(this.teksSoal, this.opsiJawaban);

  bool cekJawaban(int jawaban);
}
