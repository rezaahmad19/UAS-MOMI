import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'firebase_options.dart'; // File otomatis dari flutterfire
import 'controllers/auth_controller.dart';
import 'views/auth/login_view.dart';
import 'views/game/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  Get.put(AuthController()); // Jalankan Auth Controller
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Math Quiz',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainGate(),
      getPages: [
        GetPage(name: '/login', page: () => LoginView()),
        GetPage(name: '/home', page: () => const HomeView()),
      ],
    );
  }
}

// Gerbang Pengecekan Login
class MainGate extends StatelessWidget {
  const MainGate({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<AuthController>(
      init: AuthController(),
      builder: (auth) {
        return auth.user.value != null ? const HomeView() : LoginView();
      },
    );
  }
}