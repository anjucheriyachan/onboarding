import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_svg/flutter_svg.dart';
import 'phone_otp_screen.dart';
import 'email_otp_screen.dart';
import 'consent_screen.dart';

/// Registration Screen with Auto Country Detection
/// India: Phone + OTP + Google + Apple
/// Other Countries: Email + OTP + Google + Apple
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({Key? key}) : super(key: key);

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _inputController = TextEditingController();
  String _selectedCountryCode = '+91';
  String _selectedCountryFlag = '🇮🇳';
  String _selectedCountryName = 'India';
  bool _isButtonEnabled = false;
  bool _isDetectingCountry = true;

  // Countries configuration
  final Map<String, Map<String, dynamic>> _countries = {
    '🇮🇳 India': {
      'code': '+91',
      'flag': '🇮🇳',
      'name': 'India',
      'usePhone': true,
      'maxDigits': 10,
    },
    '🇦🇪 UAE': {
      'code': '+971',
      'flag': '🇦🇪',
      'name': 'UAE',
      'usePhone': false,
      'maxDigits': 9,
    },
    '🇸🇦 Saudi Arabia': {
      'code': '+966',
      'flag': '🇸🇦',
      'name': 'Saudi Arabia',
      'usePhone': false,
      'maxDigits': 9,
    },
    '🇴🇲 Oman': {
      'code': '+968',
      'flag': '🇴🇲',
      'name': 'Oman',
      'usePhone': false,
      'maxDigits': 8,
    },
    '🇶🇦 Qatar': {
      'code': '+974',
      'flag': '🇶🇦',
      'name': 'Qatar',
      'usePhone': false,
      'maxDigits': 8,
    },
    '🇰🇼 Kuwait': {
      'code': '+965',
      'flag': '🇰🇼',
      'name': 'Kuwait',
      'usePhone': false,
      'maxDigits': 8,
    },
    '🇧🇭 Bahrain': {
      'code': '+973',
      'flag': '🇧🇭',
      'name': 'Bahrain',
      'usePhone': false,
      'maxDigits': 8,
    },
    '🇵🇰 Pakistan': {
      'code': '+92',
      'flag': '🇵🇰',
      'name': 'Pakistan',
      'usePhone': false,
      'maxDigits': 10,
    },
    '🇧🇩 Bangladesh': {
      'code': '+880',
      'flag': '🇧🇩',
      'name': 'Bangladesh',
      'usePhone': false,
      'maxDigits': 10,
    },
  };

  bool get _isIndia => _selectedCountryCode == '+91';

  int get _maxDigits {
    final country = _countries.values.firstWhere(
      (c) => c['code'] == _selectedCountryCode,
      orElse: () => {'maxDigits': 10},
    );
    return country['maxDigits'] ?? 10;
  }

  @override
  void initState() {
    super.initState();
    _inputController.addListener(_validateInput);
    _detectUserCountry();
  }

  /// Detect user's country based on IP geolocation
  Future<void> _detectUserCountry() async {
    try {
      print('Detecting user country...');

      // Call IP geolocation API
      final response = await http
          .get(Uri.parse('https://ipapi.co/json/'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final countryCode = data['country_calling_code']; // e.g., "+91"

        print('Detected country code: $countryCode');

        // Find matching country in our list
        final detectedCountry = _countries.values.firstWhere(
          (c) => c['code'] == countryCode,
          orElse: () => _countries.values.first,
        );

        if (mounted) {
          setState(() {
            _selectedCountryCode = detectedCountry['code'];
            _selectedCountryFlag = detectedCountry['flag'];
            _selectedCountryName = detectedCountry['name'];
            _isDetectingCountry = false;
          });

          print('Auto-selected country: $_selectedCountryName');
        }
      } else {
        _fallbackToIndia();
      }
    } catch (e) {
      print('Error detecting country: $e');
      _fallbackToIndia();
    }
  }

  void _fallbackToIndia() {
    if (mounted) {
      setState(() {
        _isDetectingCountry = false;
      });
      print('Defaulting to India');
    }
  }

  void _validateInput() {
    setState(() {
      if (_isIndia) {
        // Phone validation for India
        _isButtonEnabled = _inputController.text.length == _maxDigits;
      } else {
        // Email validation for other countries
        _isButtonEnabled = _isValidEmail(_inputController.text);
      }
    });
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  Future<void> _continue() async {
    if (!_isButtonEnabled) return;

    if (_isIndia) {
      // Phone + OTP flow for India
      final phoneNumber = _selectedCountryCode + _inputController.text;
      _sendPhoneOTP(phoneNumber);
    } else {
      // Email + OTP flow for other countries
      final email = _inputController.text;
      _sendEmailOTP(email);
    }
  }

  Future<void> _sendPhoneOTP(String phoneNumber) async {
    print('Sending SMS OTP to: $phoneNumber');

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFFFF8C69)),
      ),
    );

    // TODO: Implement actual SMS OTP sending
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      Navigator.pop(context);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PhoneOTPScreen(phoneNumber: phoneNumber),
        ),
      );
    }
  }

  Future<void> _sendEmailOTP(String email) async {
    print('Sending Email OTP to: $email');

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFFFF8C69)),
      ),
    );

    // TODO: Implement actual Email OTP sending
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      Navigator.pop(context);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => EmailOTPScreen(email: email)),
      );
    }
  }

  Future<void> _signInWithApple() async {
    print('Apple Sign In');
    // TODO: Implement Apple Sign In
    // Skip all verification steps
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ConsentScreen()),
    );
  }

  Future<void> _signInWithGoogle() async {
    print('Google Sign In');
    // TODO: Implement Google Sign In
    // Skip all verification steps
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ConsentScreen()),
    );
  }

  void _showCountryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Color(0xFFFFFFFF),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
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
                'Select Country',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: Color(0xFFE0E0E0)),
              Expanded(
                child: ListView(
                  children: _countries.entries.map((entry) {
                    final country = entry.value;
                    final isSelected = country['code'] == _selectedCountryCode;

                    return ListTile(
                      leading: Text(
                        country['flag'],
                        style: const TextStyle(fontSize: 32),
                      ),
                      title: Text(
                        country['name'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: const Color(0xFF1A1A1A),
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            country['code'],
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF4A4A4A),
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (isSelected)
                            const Icon(
                              Icons.check_circle,
                              color: Color(0xFF4CAF50),
                              size: 24,
                            ),
                        ],
                      ),
                      onTap: () {
                        setState(() {
                          _selectedCountryCode = country['code'];
                          _selectedCountryFlag = country['flag'];
                          _selectedCountryName = country['name'];
                          _inputController.clear();
                          _isButtonEnabled = false;
                        });
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator while detecting country
    if (_isDetectingCountry) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFFBF5), Color(0xFFFFF5EE)],
            ),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(color: Color(0xFFFF8C69)),
                SizedBox(height: 16),
                Text(
                  'Detecting your location...',
                  style: TextStyle(fontSize: 16, color: Color(0xFF4A4A4A)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBF5), Color(0xFFFFF5EE)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom -
                    32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF1A1A1A),
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFE0E0E0)),
                        ),
                        child: const Text(
                          'Step 1 of 4',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4A4A4A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Icon (changes based on country)
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFF3E0),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          _isIndia ? '📱' : '✉️',
                          style: const TextStyle(fontSize: 40),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Heading
                  const Center(
                    child: Text(
                      'Create Parent Account',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Subheading (changes based on country)
                  Center(
                    child: Text(
                      _isIndia
                          ? 'Enter your phone number to\nsave your child\'s progress'
                          : 'Enter your email address to\nsave your child\'s progress',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Color(0xFF4A4A4A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Input label (changes based on country)
                  Text(
                    _isIndia ? 'Phone Number' : 'Email Address',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Input field (changes based on country)
                  if (_isIndia) _buildPhoneInput() else _buildEmailInput(),

                  const SizedBox(height: 10),

                  // Helper text (changes based on country)
                  Row(
                    children: [
                      const Icon(
                        Icons.lock_outline,
                        size: 16,
                        color: Color(0xFF4A4A4A),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          _isIndia
                              ? 'We\'ll send you a verification code via SMS'
                              : 'We\'ll send you a verification code via email',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF4A4A4A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Continue button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _isButtonEnabled ? _continue : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF8C69),
                        disabledBackgroundColor: const Color(0xFFE0E0E0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Send Code',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: _isButtonEnabled
                                  ? const Color(0xFFFFFFFF)
                                  : const Color(0xFFBDBDBD),
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            color: _isButtonEnabled
                                ? const Color(0xFFFFFFFF)
                                : const Color(0xFFBDBDBD),
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // OR divider
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          color: const Color(0xFFE0E0E0),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF9E9E9E),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: const Color(0xFFE0E0E0),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Social login buttons (Icon-only)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Apple Sign In Button
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFF000000),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF000000).withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: _signInWithApple,
                            borderRadius: BorderRadius.circular(12),
                            child: const Center(
                              child: Icon(
                                Icons.apple,
                                color: Color(0xFFFFFFFF),
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Google Sign In Button (SVG contains entire button design)
                      GestureDetector(
                        onTap: _signInWithGoogle,
                        child: _buildGoogleButton(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Privacy notice
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'By continuing, you agree to our Terms of Service and Privacy Policy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9E9E9E),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Add extra space for keyboard
                  SizedBox(
                    height: MediaQuery.of(context).viewInsets.bottom > 0
                        ? 20
                        : 0,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoogleButton() {
    return SvgPicture.asset(
      'assets/images/google_sign_in.svg',
      width: 56,
      height: 56,
    );
  }

  Widget _buildPhoneInput() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _isButtonEnabled
              ? const Color(0xFF4CAF50)
              : const Color(0xFFE0E0E0),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            onTap: _showCountryPicker,
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(10),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
              child: Row(
                children: [
                  Text(
                    _selectedCountryFlag,
                    style: const TextStyle(fontSize: 24),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _selectedCountryCode,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: Color(0xFF4A4A4A),
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
          Container(width: 1, height: 35, color: const Color(0xFFE0E0E0)),
          Expanded(
            child: TextField(
              controller: _inputController,
              keyboardType: TextInputType.phone,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(_maxDigits),
              ],
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1A1A1A),
                letterSpacing: 0.5,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '0' * _maxDigits,
                hintStyle: const TextStyle(
                  color: Color(0xFFBDBDBD),
                  fontWeight: FontWeight.normal,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                suffixIcon: _inputController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Color(0xFFBDBDBD)),
                        onPressed: () => _inputController.clear(),
                      )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailInput() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _isButtonEnabled
              ? const Color(0xFF4CAF50)
              : const Color(0xFFE0E0E0),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // InkWell(
          //   onTap: _showCountryPicker,
          //   borderRadius: const BorderRadius.horizontal(
          //     left: Radius.circular(10),
          //   ),
          //   child: Container(
          //     padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
          //     child: Row(
          //       children: [
          //         Text(
          //           _selectedCountryFlag,
          //           style: const TextStyle(fontSize: 24),
          //         ),
          //         const SizedBox(width: 4),
          //         const Icon(
          //           Icons.keyboard_arrow_down,
          //           color: Color(0xFF4A4A4A),
          //           size: 20,
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          // Container(width: 1, height: 35, color: const Color(0xFFE0E0E0)),
          Expanded(
            child: TextField(
              controller: _inputController,
              keyboardType: TextInputType.emailAddress,
              autofocus: true,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1A1A1A),
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'email@example.com',
                hintStyle: const TextStyle(
                  color: Color(0xFFBDBDBD),
                  fontWeight: FontWeight.normal,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                suffixIcon: _inputController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Color(0xFFBDBDBD)),
                        onPressed: () => _inputController.clear(),
                      )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
