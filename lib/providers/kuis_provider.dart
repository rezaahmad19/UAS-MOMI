import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/pengguna.dart';
import '../models/peringkat.dart';
import '../models/soal.dart';
import '../models/soal_matematika.dart';
import '../models/tingkat_kesulitan.dart';

class KuisProvider extends ChangeNotifier {
  // ============================
  // 1. BAGIAN USER & SESSION
  // ============================
  Pengguna? _pengguna;
  Pengguna? get pengguna => _pengguna;

  // Variabel Statistik (untuk Profil)
  int skorTerakhir = 0;
  int totalSkor = 0;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final nama = prefs.getString('nama_user');

    if (nama != null) {
      _pengguna = Pengguna(nama: nama);
      skorTerakhir = prefs.getInt('skor_terakhir') ?? 0;
      totalSkor = prefs.getInt('total_skor') ?? 0;
    }
    notifyListeners();
  }

  Future<void> setPengguna(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    _pengguna = Pengguna(nama: nama);
    await prefs.setString('nama_user', nama);

    // Reset statistik saat ganti user baru
    skorTerakhir = prefs.getInt('skor_terakhir') ?? 0;
    totalSkor = prefs.getInt('total_skor') ?? 0;

    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('nama_user');
    _pengguna = null;
    notifyListeners();
  }

  // ============================
  // 2. BAGIAN GAME ARCADE
  // ============================
  TingkatKesulitan? kesulitan;

  List<Soal> daftarSoal = [];
  int indexSoal = 0;
  int skor = 0;
  bool isGameOver = false;

  Timer? _gameTimer;
  int sisaWaktu = 60;
  DateTime? _waktuSoalMuncul;

  // --- VARIABEL NOTIFIKASI POIN (BARU) ---
  String? notifikasiPoin;
  Timer? _timerNotifikasi;

  Soal? get soalAktif => daftarSoal.isNotEmpty ? daftarSoal.last : null;

  void mulaiGame(TingkatKesulitan t) {
    kesulitan = t;
    skor = 0;
    indexSoal = 0;
    isGameOver = false;
    daftarSoal.clear();

    // --- ATUR WAKTU BERDASARKAN KESULITAN ---
    switch (t) {
      case TingkatKesulitan.mudah:
        sisaWaktu = 30; // 30 Detik
        break;
      case TingkatKesulitan.sedang:
        sisaWaktu = 60; // 1 Menit
        break;
      case TingkatKesulitan.sulit:
        sisaWaktu = 150; // 2 Menit 30 Detik (2 * 60 + 30)
        break;
    }
    // ----------------------------------------

    _generateSoalBaru();
    _startTimer();

    notifyListeners();
  }

  void _generateSoalBaru() {
    daftarSoal.add(SoalMatematika.generate(kesulitan: kesulitan));
    _waktuSoalMuncul = DateTime.now();
  }

  void _startTimer() {
    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (sisaWaktu > 0) {
        sisaWaktu--;
        notifyListeners();
      } else {
        finishGame();
      }
    });
  }

  // --- LOGIKA MEMUNCULKAN NOTIFIKASI ---
  void _tampilkanNotifikasi(String pesan) {
    _timerNotifikasi?.cancel();
    notifikasiPoin = pesan;
    notifyListeners();

    // Hilang setelah 0.8 detik
    _timerNotifikasi = Timer(const Duration(milliseconds: 800), () {
      notifikasiPoin = null;
      notifyListeners();
    });
  }

  void jawabSoal(int jawaban) {
    if (isGameOver) return;

    final soal = soalAktif;
    if (soal == null) return;

    if (soal.cekJawaban(jawaban)) {
      // BENAR
      final durasi = DateTime.now().difference(_waktuSoalMuncul!).inSeconds;

      int poinDasar = 20;
      int bonus = (durasi < 3) ? 10 : 0;
      int totalDapat = poinDasar + bonus;

      skor += totalDapat;

      // Panggil Notifikasi
      if (bonus > 0) {
        _tampilkanNotifikasi("+$totalDapat (Cepat!)");
      } else {
        _tampilkanNotifikasi("+$totalDapat");
      }

      indexSoal++;
      _generateSoalBaru();
      notifyListeners();
    } else {
      // SALAH
      finishGame();
    }
  }

  Future<void> finishGame() async {
    _gameTimer?.cancel();
    isGameOver = true;

    // Simpan Data
    skorTerakhir = skor;
    totalSkor += skor;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('skor_terakhir', skorTerakhir);
    await prefs.setInt('total_skor', totalSkor);

    // Simpan ke Leaderboard
    if (_pengguna != null) {
      await prefs.setInt('peringkat_${_pengguna!.nama}', totalSkor);
    }

    await loadPeringkat();
    notifyListeners();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _timerNotifikasi?.cancel();
    super.dispose();
  }

  // ============================
  // 3. BAGIAN PERINGKAT
  // ============================
  List<Peringkat> daftarPeringkat = [];

  Future<void> loadPeringkat() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Peringkat> hasil = [];

    final keys = prefs.getKeys();
    for (final key in keys) {
      if (key.startsWith('peringkat_')) {
        final namaUser = key.replaceFirst('peringkat_', '');
        final skorUser = prefs.getInt(key) ?? 0;
        hasil.add(Peringkat(namaUser, skorUser));
      }
    }

    hasil.sort((a, b) => b.skor.compareTo(a.skor));
    daftarPeringkat = hasil;
    notifyListeners();
  }
}