import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../lessons/lesson_complete_screen.dart';
import '../registration/registration_screen.dart';

/// Welcome Screen
/// First screen after splash - shows app value proposition
/// User can start free trial lesson or sign in
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  // Animation controllers
  late AnimationController _contentController;
  late AnimationController _buttonController;

  // Animations
  late Animation<double> _contentFadeAnimation;
  late Animation<Offset> _contentSlideAnimation;
  late Animation<double> _buttonScaleAnimation;

  // Language selector
  String _selectedLanguage = 'English';
  final Map<String, String> _languages = {
    'English': '🇺🇸',
    'हिन्दी': '🇮🇳',
    'العربية': '🇸🇦',
  };

  @override
  void initState() {
    super.initState();
    // Set status bar
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    // Content animation (fade + slide)
    _contentController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _contentFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _contentController, curve: Curves.easeIn),
    );

    _contentSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _contentController, curve: Curves.easeOut),
        );

    // Button animation (scale)
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _buttonScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.elasticOut),
    );
  }

  void _startAnimations() {
    // Start content animation immediately
    _contentController.forward();

    // Start button animation after short delay
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        _buttonController.forward();
      }
    });
  }

  void _startFreeTrial() {
    // Navigate to lesson complete screen
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const LessonCompleteScreen()),
    );
  }

  void _showLanguageSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFFFFFFFF),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Choose Language',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: Color(0xFFE0E0E0)),
              ..._languages.entries.map((entry) {
                final isSelected = entry.key == _selectedLanguage;
                return ListTile(
                  leading: Text(
                    entry.value,
                    style: const TextStyle(fontSize: 32),
                  ),
                  title: Text(
                    entry.key,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: const Color(0xFF1A1A1A),
                    ),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle, color: Color(0xFF4CAF50))
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedLanguage = entry.key;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _signIn() {
    // Navigate to registration screen
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const RegistrationScreen()));
  }

  @override
  void dispose() {
    _contentController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Language selector
                    InkWell(
                      onTap: _showLanguageSelector,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFE0E0E0)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _languages[_selectedLanguage] ?? '🇺🇸',
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _selectedLanguage,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              size: 18,
                              color: Color(0xFF4A4A4A),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Sign in button
                    TextButton(
                      onPressed: _signIn,
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF2196F3),
                      ),
                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Main content - optimized for single screen
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      // Hero image - reduced height
                      Container(
                        width: double.infinity,
                        height:
                            size.height *
                            0.2, // Further reduced for single screen
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            20,
                          ), // Border radius 20 as requested
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF000000).withOpacity(0.04),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            'assets/images/welcome_image.webp',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF3E0),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '👨‍👩‍👧',
                                        style: TextStyle(fontSize: 40),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        '📚',
                                        style: TextStyle(fontSize: 35),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Content with animations
                      AnimatedBuilder(
                        animation: _contentController,
                        builder: (context, child) {
                          return FadeTransition(
                            opacity: _contentFadeAnimation,
                            child: SlideTransition(
                              position: _contentSlideAnimation,
                              child: Column(
                                children: [
                                  // Heading - reduced size
                                  const Text(
                                    'Learn to Read English\nwith Apty',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 24, // Reduced from 28
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1A1A1A),
                                      height: 1.2, // Reduced from 1.3
                                    ),
                                  ),
                                  const SizedBox(height: 12), // Reduced from 16
                                  // Rating - smaller
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ...List.generate(5, (index) {
                                        return const Icon(
                                          Icons.star,
                                          color: Color(0xFFFFB300),
                                          size: 16, // Reduced from 20
                                        );
                                      }),
                                      const SizedBox(
                                        width: 6,
                                      ), // Reduced from 8
                                      const Text(
                                        '4.8/5',
                                        style: TextStyle(
                                          fontSize: 14, // Reduced from 15
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF4A4A4A),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20), // Reduced from 32
                                  // Divider - smaller
                                  Container(
                                    width: 50, // Reduced from 60
                                    height: 2, // Reduced from 3
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFFFF8C69),
                                          Color(0xFFFFB300),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  const SizedBox(height: 20), // Reduced from 32
                                  // Free trial offer - compact version
                                  Container(
                                    padding: const EdgeInsets.all(
                                      16,
                                    ), // Reduced from 20
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFFFFF),
                                      borderRadius: BorderRadius.circular(
                                        12,
                                      ), // Reduced from 16
                                      border: Border.all(
                                        color: const Color(0xFFE0E0E0),
                                        width: 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(
                                            0xFF000000,
                                          ).withOpacity(0.04),
                                          blurRadius: 8, // Reduced from 12
                                          offset: const Offset(
                                            0,
                                            2,
                                          ), // Reduced from 4
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.card_giftcard,
                                              color: Color(0xFFFF8C69),
                                              size: 20, // Reduced from 24
                                            ),
                                            SizedBox(
                                              width: 6,
                                            ), // Reduced from 8
                                            Flexible(
                                              child: Text(
                                                'Start Your Child\'s FREE Lesson',
                                                style: TextStyle(
                                                  fontSize:
                                                      16, // Reduced from 18
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF1A1A1A),
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 12,
                                        ), // Reduced from 20
                                        _buildFeature(
                                          '🅰️',
                                          'Letter S and its sound',
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ), // Reduced from 12
                                        _buildFeature(
                                          '🎮',
                                          'Videos & Activities',
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ), // Reduced from 12
                                        _buildFeature('⏱️', 'Takes 15 minutes'),
                                        const SizedBox(
                                          height: 12,
                                        ), // Reduced from 20
                                        const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.check_circle,
                                              color: Color(0xFF4CAF50),
                                              size: 16, // Reduced from 18
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ), // Reduced from 6
                                            Text(
                                              'No signup',
                                              style: TextStyle(
                                                fontSize: 12, // Reduced from 14
                                                color: Color(0xFF4A4A4A),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 8,
                                            ), // Reduced from 12
                                            Text(
                                              '•',
                                              style: TextStyle(
                                                color: Color(0xFFBDBDBD),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 8,
                                            ), // Reduced from 12
                                            Icon(
                                              Icons.check_circle,
                                              color: Color(0xFF4CAF50),
                                              size: 16, // Reduced from 18
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ), // Reduced from 6
                                            Text(
                                              'No credit card',
                                              style: TextStyle(
                                                fontSize: 12, // Reduced from 14
                                                color: Color(0xFF4A4A4A),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(
                        height: 15,
                      ), // Further reduced for single screen
                      // CTA Button with animation - compact
                      AnimatedBuilder(
                        animation: _buttonScaleAnimation,
                        builder: (context, child) {
                          return ScaleTransition(
                            scale: _buttonScaleAnimation,
                            child: SizedBox(
                              width: double.infinity,
                              height: 48, // Reduced from 56
                              child: ElevatedButton(
                                onPressed: _startFreeTrial,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF8C69),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      10,
                                    ), // Reduced from 12
                                  ),
                                  elevation: 0,
                                  shadowColor: Colors.transparent,
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.play_circle_filled,
                                      color: Color(0xFFFFFFFF),
                                      size: 20, // Reduced from 24
                                    ),
                                    SizedBox(width: 8), // Reduced from 12
                                    Text(
                                      'Start Learning →',
                                      style: TextStyle(
                                        fontSize: 16, // Reduced from 18
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFFFFFF),
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(
                        height: 8,
                      ), // Further reduced for single screen
                      // View all levels link - compact
                      AnimatedBuilder(
                        animation: _buttonScaleAnimation,
                        builder: (context, child) {
                          return FadeTransition(
                            opacity: _buttonScaleAnimation,
                            child: TextButton(
                              onPressed: () {
                                // TODO: Navigate to levels overview
                              },
                              child: const Text(
                                'View all levels',
                                style: TextStyle(
                                  fontSize: 14, // Reduced from 15
                                  color: Color(0xFF2196F3),
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(
                        height: 10,
                      ), // Further reduced for single screen
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeature(String emoji, String text) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 20)), // Reduced from 24
        const SizedBox(width: 8), // Reduced from 12
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF4A4A4A),
          ), // Reduced from 15
        ),
      ],
    );
  }
}
