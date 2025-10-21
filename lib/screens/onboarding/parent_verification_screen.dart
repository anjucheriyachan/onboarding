import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
import '../registration/registration_screen.dart';

/// Parent Verification Screen
/// Simple math verification to ensure an adult is creating the account
class ParentVerificationScreen extends StatefulWidget {
  const ParentVerificationScreen({Key? key}) : super(key: key);

  @override
  State<ParentVerificationScreen> createState() =>
      _ParentVerificationScreenState();
}

class _ParentVerificationScreenState extends State<ParentVerificationScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _answerController = TextEditingController();
  late MathProblem _currentProblem;
  bool _showError = false;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    // Generate random math problem
    _currentProblem = _getRandomProblem();

    // Initialize shake animation
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _shakeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
  }

  MathProblem _getRandomProblem() {
    final problems = [
      MathProblem(num1: 6, num2: 8, operator: '+', answer: 14),
      MathProblem(num1: 7, num2: 5, operator: '+', answer: 12),
      MathProblem(num1: 9, num2: 4, operator: '+', answer: 13),
      MathProblem(num1: 15, num2: 7, operator: '-', answer: 8),
      MathProblem(num1: 12, num2: 5, operator: '-', answer: 7),
      MathProblem(num1: 5, num2: 3, operator: '×', answer: 15),
      MathProblem(num1: 4, num2: 6, operator: '×', answer: 24),
    ];
    return problems[Random().nextInt(problems.length)];
  }

  void _verifyAnswer() {
    final answer = int.tryParse(_answerController.text);

    if (answer == _currentProblem.answer) {
      // Correct! Navigate to next screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RegistrationScreen()),
      );
    } else {
      // Wrong answer - show error and shake
      setState(() {
        _showError = true;
      });

      // Trigger shake animation
      _shakeController.forward().then((_) => _shakeController.reset());

      // Clear input
      _answerController.clear();

      // Announce error for accessibility
      // Note: For accessibility announcements, you would typically use
      // a screen reader service or accessibility framework

      // Hide error after 2 seconds
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            _showError = false;
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _answerController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFBF5), // Cream
              Color(0xFFFFF5EE), // Light peach
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Back button
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF1A1A1A),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                // Icon
                const Text('👨‍👩‍👧', style: TextStyle(fontSize: 50)),

                const SizedBox(height: 16),

                // Heading
                const Text(
                  'Parent Verification',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),

                const SizedBox(height: 12),

                // Explanation
                const Text(
                  'For children\'s safety, we need to verify \n you\'re a parent',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: Color(0xFF4A4A4A),
                  ),
                ),

                const SizedBox(height: 20),

                // Divider
                Container(
                  width: 60,
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF8C69), Color(0xFFFFB300)],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                const SizedBox(height: 20),

                // Math question
                Text(
                  _currentProblem.question,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                  ),
                ),

                const SizedBox(height: 16),

                // Answer input with shake animation
                AnimatedBuilder(
                  animation: _shakeAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(
                        10 * sin(_shakeAnimation.value * pi * 3),
                        0,
                      ),
                      child: child,
                    );
                  },
                  child: SizedBox(
                    width: 100,
                    child: Semantics(
                      label: 'Parent verification math problem answer',
                      child: TextField(
                        controller: _answerController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        autofocus: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(3),
                        ],
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A1A),
                        ),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFFFFFFFF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: _showError
                                  ? const Color(0xFFF44336)
                                  : const Color(0xFFE0E0E0),
                              width: 2,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: _showError
                                  ? const Color(0xFFF44336)
                                  : const Color(0xFFE0E0E0),
                              width: 2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: _showError
                                  ? const Color(0xFFF44336)
                                  : const Color(0xFFFF8C69),
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                        ),
                        onSubmitted: (_) => _verifyAnswer(),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Error message
                AnimatedOpacity(
                  opacity: _showError ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: const Text(
                    '❌ Incorrect. Please try again',
                    style: TextStyle(fontSize: 12, color: Color(0xFFF44336)),
                  ),
                ),

                const SizedBox(height: 8),

                // Continue button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _verifyAnswer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF8C69),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Continue →',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Math Problem Model
class MathProblem {
  final int num1;
  final int num2;
  final String operator;
  final int answer;

  MathProblem({
    required this.num1,
    required this.num2,
    required this.operator,
    required this.answer,
  });

  String get question => 'What is $num1 $operator $num2?';
}

/// Placeholder for Phone Number Screen - replace with your actual screen
class PhoneNumberScreen extends StatelessWidget {
  const PhoneNumberScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phone Number'),
        backgroundColor: const Color(0xFFFF8C69),
      ),
      body: const Center(
        child: Text(
          'Phone Number Screen\n(Replace with your actual screen)',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
