import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/pengguna.dart';
import '../models/peringkat.dart';
import '../models/soal.dart';
import '../models/soal_matematika.dart';
import '../models/tingkat_kesulitan.dart';

class KuisProvider extends ChangeNotifier {
  // LOGIN / PENGGUNA

  Pengguna? _pengguna;
  Pengguna? get pengguna => _pengguna;

  Future<void> setPengguna(String nama) async {
    final prefs = await SharedPreferences.getInstance();

    _pengguna = Pengguna(nama: nama);

    totalSkor = prefs.getInt('user_${nama}_totalSkor') ?? 0;
    skorTerakhir = prefs.getInt('user_${nama}_skorTerakhir') ?? 0;
    levelMudahTerbuka = prefs.getInt('user_${nama}_level_mudah') ?? 1;
    levelSedangTerbuka = prefs.getInt('user_${nama}_level_sedang') ?? 1;
    levelSulitTerbuka = prefs.getInt('user_${nama}_level_sulit') ?? 1;

    await prefs.setString('nama', nama);
    await loadPeringkat();

    notifyListeners();
  }

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final nama = prefs.getString('nama');

    if (nama != null) {
      _pengguna = Pengguna(nama: nama);
    }
    await loadPeringkat();

    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    _pengguna = null;
    notifyListeners();
  }

  // GAME STATE

  TingkatKesulitan? kesulitan;
  int level = 1;
  int indexSoal = 0;
  int skor = 0;
  int skorTerakhir = 0;
  int totalSkor = 0;

  List<Soal> daftarSoal = [];

  Soal? get soalAktif =>
      indexSoal < daftarSoal.length ? daftarSoal[indexSoal] : null;

  bool get selesai => indexSoal >= daftarSoal.length;

  // LOGIKA GAME

  void pilihKesulitan(TingkatKesulitan t) {
    kesulitan = t;
    notifyListeners();
  }

  void mulaiLevel(int lvl) {
    levelSekarang = lvl;
    level = lvl;
    skor = 0;
    indexSoal = 0;

    daftarSoal = List.generate(
      5,
      (_) => SoalMatematika.generate(kesulitan: kesulitan),
    );

    notifyListeners();
  }

  void jawabSoal(int jawaban) {
    final soal = soalAktif;
    if (soal == null) return;

    if (soal.cekJawaban(jawaban)) {
      skor += 20;
    }

    indexSoal++;

    // selesai main → simpan peringkat
    if (selesai) {
      _selesaiLevel();
      simpanPeringkat();
    }

    notifyListeners();
  }

  Future<void> _selesaiLevel() async {
    if (_pengguna == null || kesulitan == null) return;

    final prefs = await SharedPreferences.getInstance();
    final nama = _pengguna!.nama;

    skorTerakhir = skor;
    totalSkor += skor;

    // BUKA LEVEL SESUAI KESULITAN
    if (kesulitan == TingkatKesulitan.mudah &&
        levelSekarang >= levelMudahTerbuka) {
      levelMudahTerbuka++;
    }

    if (kesulitan == TingkatKesulitan.sedang &&
        levelSekarang >= levelSedangTerbuka) {
      levelSedangTerbuka++;
    }

    if (kesulitan == TingkatKesulitan.sulit &&
        levelSekarang >= levelSulitTerbuka) {
      levelSulitTerbuka++;
    }

    // SIMPAN
    await prefs.setInt('user_${nama}_totalSkor', totalSkor);
    await prefs.setInt('user_${nama}_skorTerakhir', skorTerakhir);
    await prefs.setInt('user_${nama}_level_mudah', levelMudahTerbuka);
    await prefs.setInt('user_${nama}_level_sedang', levelSedangTerbuka);
    await prefs.setInt('user_${nama}_level_sulit', levelSulitTerbuka);

    notifyListeners();
  }

  // PERINGKAT & LEVEL

  List<Peringkat> daftarPeringkat = [];
  int levelMudahTerbuka = 1;
  int levelSedangTerbuka = 1;
  int levelSulitTerbuka = 1;

  int levelSekarang = 1;

  int get levelTerbuka {
    switch (kesulitan) {
      case TingkatKesulitan.mudah:
        return levelMudahTerbuka;
      case TingkatKesulitan.sedang:
        return levelSedangTerbuka;
      case TingkatKesulitan.sulit:
        return levelSulitTerbuka;
      default:
        return 1;
    }
  }

  Future<void> simpanPeringkat() async {
    if (_pengguna == null) return;

    final prefs = await SharedPreferences.getInstance();
    final nama = _pengguna!.nama;

    await prefs.setInt('peringkat_$nama', totalSkor);

    await loadPeringkat();

    notifyListeners();
  }

  Future<void> loadPeringkat() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Peringkat> hasil = [];

    for (final key in prefs.getKeys()) {
      if (key.startsWith('peringkat_')) {
        final nama = key.replaceFirst('peringkat_', '');
        final skor = prefs.getInt(key) ?? 0;

        hasil.add(Peringkat(nama, skor));
      }
    }

    daftarPeringkat = hasil;
    notifyListeners();
  }
}
