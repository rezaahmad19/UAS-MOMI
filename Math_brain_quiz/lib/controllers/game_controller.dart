import 'dart:async';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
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

  void startGame(String levelType) {
    levelName.value = levelType;
    _mathLogic = LevelFactory.getLevel(levelType);
    score.value = 0;
    questionNumber.value = 1;
    timeLeft.value = 30;
    nextQuestion();
    startTimer();
  }

  void nextQuestion() {
    currentQuestion.value = _mathLogic.generateQuestion();
    options.value = _mathLogic.generateOptions();
  }

  void checkAnswer(int selectedAnswer) {
    if (selectedAnswer == _mathLogic.correctAnswer) {
      score.value += 100;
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
    User? user = _auth.currentUser;
    if (user != null) {
      var docRef = _db.collection('users').doc(user.uid);
      var docSnap = await docRef.get();
      if (docSnap.exists) {
        int currentHigh = docSnap.data()?['high_score'] ?? 0;
        if (score.value > currentHigh) {
          await docRef.update({'high_score': score.value});
        }
      }
    }
    Get.defaultDialog(
      title: "GAME OVER",
      middleText: "Skor Akhir: ${score.value}",
      textConfirm: "Main Lagi",
      textCancel: "Menu",
      confirmTextColor: Colors.white,
      onConfirm: () { Get.back(); startGame(levelName.value); },
      onCancel: () => Get.offAllNamed('/home'),
      barrierDismissible: false,
    );
  }
}