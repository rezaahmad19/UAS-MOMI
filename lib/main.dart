import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/kuis_provider.dart';
import 'screens/login.dart';
import 'screens/dashboard.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => KuisProvider()..loadSession(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Consumer<KuisProvider>(
        builder: (context, kuis, _) {
          if (kuis.pengguna == null) {
            return const Login();
          }
          return const Dashboard();
        },
      ),
    );
  }
}
