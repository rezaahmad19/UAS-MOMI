import 'dart:async';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart'; // Import Audio
import '../models/math_oop.dart';

class GameController extends GetxController {
  var currentQuestion = "".obs;
  var options = <int>[].obs;
  var score = 0.obs;
  var timeLeft = 30.obs;
  var levelName = "Mudah".obs;
  var questionNumber = 1.obs;

  late MathLevel _mathLogic;
  Timer? _timer;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Variabel Audio
  final AudioPlayer _audioPlayer = AudioPlayer();
  DateTime? _questionStartTime;

  @override
  void onClose() {
    // Matikan musik & timer saat keluar dari halaman game
    _audioPlayer.stop();
    _audioPlayer.dispose();
    _timer?.cancel();
    super.onClose();
  }

  void startGame(String levelType) async {
    levelName.value = levelType;
    _mathLogic = LevelFactory.getLevel(levelType);

    score.value = 0;
    questionNumber.value = 1;
    timeLeft.value = _mathLogic.gameDuration;

    // -- MULAI MUSIK --
    try {
      // Set volume ke 50% biar gak kaget
      await _audioPlayer.setVolume(0.5);
      // Set mode looping (berputar terus)
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      // Play file dari assets
      await _audioPlayer.play(AssetSource('audio/bgm.mp3'));
    } catch (e) {
      print("Gagal memutar musik: $e");
    }

    nextQuestion();
    startTimer();
  }

  void nextQuestion() {
    currentQuestion.value = _mathLogic.generateQuestion();
    options.value = _mathLogic.generateOptions();
    _questionStartTime = DateTime.now();
  }

  void checkAnswer(int selectedAnswer) {
    if (selectedAnswer == _mathLogic.correctAnswer) {
      // Logika Poin & Bonus
      int pointsEarned = _mathLogic.baseScore;
      if (_questionStartTime != null) {
        int durationInSeconds = DateTime.now().difference(_questionStartTime!).inSeconds;
        if (durationInSeconds < _mathLogic.bonusThreshold) {
          pointsEarned += _mathLogic.bonusScore;
          Get.snackbar("BONUS! ⚡", "Cepat sekali! +${_mathLogic.bonusScore} Poin",
              backgroundColor: Colors.amber, snackPosition: SnackPosition.TOP, duration: const Duration(milliseconds: 800));
        }
      }
      score.value += pointsEarned;
      questionNumber.value++;
      nextQuestion();
    } else {
      gameOver(isSuccess: false);
    }
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft.value > 0) {
        timeLeft.value--;
      } else {
        gameOver(isSuccess: false);
      }
    });
  }

  Future<void> gameOver({required bool isSuccess}) async {
    _timer?.cancel();
    _audioPlayer.stop(); // Stop musik saat Game Over

    User? user = _auth.currentUser;
    if (user != null) {
      var docRef = _db.collection('users').doc(user.uid);
      var docSnap = await docRef.get();
      if (docSnap.exists) {
        int currentHigh = docSnap.data()?['high_score'] ?? 0;
        if (score.value > currentHigh) {
          await docRef.update({'high_score': score.value});
        }
      } else {
        await docRef.set({
          'username': user.displayName ?? 'Player',
          'email': user.email,
          'high_score': score.value
        });
      }
    }

    Get.defaultDialog(
      title: "GAME OVER",
      titleStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red),
      middleText: "Skor Akhir: ${score.value}",
      actions: [
        ElevatedButton(
          onPressed: () {
            Get.back();
            startGame(levelName.value); // Restart (Musik nyala lagi)
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          child: const Text("Main Lagi"),
        ),
        TextButton(
          onPressed: () {
            _audioPlayer.stop(); // Pastikan mati saat ke menu
            Get.offAllNamed('/home');
          },
          child: const Text("Menu Utama"),
        )
      ],
      barrierDismissible: false,
    );
  }
}