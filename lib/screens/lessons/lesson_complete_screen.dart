import 'package:flutter/material.dart';
import '../onboarding/parent_verification_screen.dart';

class LessonCompleteScreen extends StatelessWidget {
  const LessonCompleteScreen({Key? key}) : super(key: key);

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
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                // Top bar with close button
                SizedBox(
                  height: 60,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 40), // Spacer for centering
                      const Text(
                        'Lesson Complete',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Color(0xFF1A1A1A)),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),

                // Celebration section
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      // // Confetti emojis
                      // const Text('🎉  🎊  ✨', style: TextStyle(fontSize: 24)),
                      // const SizedBox(height: 12),

                      // Apty celebrating image
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: const Color(0xFFFF8C69).withValues(alpha: 0.3),
                          //     blurRadius: 20,
                          //     spreadRadius: 5,
                          //   ),
                          // ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            'assets/images/happy.webp',
                            width: 150,
                            height: 150,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              print('Image loading error: $error');
                              return Container(
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFFF8C69,
                                  ).withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Icon(
                                  Icons.celebration,
                                  size: 80,
                                  color: Color(0xFFFF8C69),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Heading
                      const Text(
                        '🎉 Great Job! 🎉',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Subheading
                      const Text(
                        'You learned Letter S!',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFB93A14),
                        ),
                      ),
                    ],
                  ),
                ),

                // Stats section
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('⭐⭐⭐⭐⭐', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          const Text(
                            '47/50 points',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('⏱️', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          const Text(
                            'Time: 16 minutes',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Warning and benefits section
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      children: [
                        // Warning container
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF3E0),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(
                                0xFFFF8C69,
                              ).withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    '⚠️',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Progress Not Saved!',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFF6B35),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Create FREE account to:',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1A1A1A),
                                ),
                              ),
                              const SizedBox(height: 8),
                              _buildBenefit('✓', 'Save your progress'),
                              _buildBenefit('✓', 'Get 3 more FREE lessons'),
                              _buildBenefit('✓', 'Track learning'),
                            ],
                          ),
                        ),

                        const Spacer(),
                        const SizedBox(height: 8),
                        // Buttons section
                        Column(
                          children: [
                            // Primary button
                            ElevatedButton(
                              onPressed: () => _navigateToRegistration(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF8C69),
                                minimumSize: const Size(double.infinity, 48),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Save Progress →',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFFFFFF),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Secondary button
                            TextButton(
                              onPressed: () => _navigateToLesson2(context),
                              child: const Text(
                                'Try Lesson 2 First',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF2196F3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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

  // Helper widget for benefits
  Widget _buildBenefit(String icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 16, color: Color(0xFF4CAF50)),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: Color(0xFF4A4A4A)),
          ),
        ],
      ),
    );
  }

  void _navigateToRegistration(BuildContext context) {
    // Navigate to parent verification screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ParentVerificationScreen()),
    );
  }

  void _navigateToLesson2(BuildContext context) {
    // TODO: Implement navigation to lesson 2
    print('Navigate to lesson 2');
    // Example: Navigator.pushNamed(context, '/lesson2');
  }
}
