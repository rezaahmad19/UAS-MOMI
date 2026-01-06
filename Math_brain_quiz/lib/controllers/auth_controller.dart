import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  static AuthController instance = Get.find();

  // PERBAIKAN: Hapus tanda '_' agar bisa diakses dari main.dart
  late Rx<User?> user;

  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  void onReady() {
    super.onReady();
    // Inisialisasi user
    user = Rx<User?>(auth.currentUser);

    // Bind stream agar update otomatis
    user.bindStream(auth.userChanges());

    // Listener untuk navigasi
    ever(user, _initialScreen);
  }

  _initialScreen(User? u) {
    if (u == null) {
      Get.offAllNamed('/login');
    } else {
      Get.offAllNamed('/home');
    }
  }

  void register(String email, String password, String username) async {
    try {
      UserCredential cred = await auth.createUserWithEmailAndPassword(
          email: email,
          password: password
      );

      await db.collection('users').doc(cred.user!.uid).set({
        'username': username,
        'email': email,
        'high_score': 0,
      });

    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      Get.snackbar("Login Gagal", e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void logout() => auth.signOut();
}