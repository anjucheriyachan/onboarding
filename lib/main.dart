import 'package:flutter/material.dart';
import 'screens/onboarding/splash_screen.dart';

void main() {
  runApp(const AptyReadApp());
}

class AptyReadApp extends StatelessWidget {
  const AptyReadApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AptyRead',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(), // Start with splash
    );
  }
}
