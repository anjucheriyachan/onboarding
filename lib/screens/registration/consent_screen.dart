import 'package:flutter/material.dart';

/// Placeholder Consent Screen
/// This screen is shown after successful OTP verification
class ConsentScreen extends StatelessWidget {
  const ConsentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consent Screen'),
        backgroundColor: const Color(0xFFFF8C69),
      ),
      body: const Center(
        child: Text(
          'Consent Screen\n(Replace with your actual screen)',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
