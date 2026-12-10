import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fixly_app/core/constants/app_theme_constants.dart';
import 'package:fixly_app/features/auth/presentation/pages/new_password_page.dart';

class VerificationCodePage extends StatefulWidget {
  final String email;

  const VerificationCodePage({
    super.key,
    this.email = 'name@example.com',
  });

  @override
  State<VerificationCodePage> createState() => _VerificationCodePageState();
}

class _VerificationCodePageState extends State<VerificationCodePage> {
  static const int _otpLength = 4;
  static const int _initialSeconds = 44;

  final List<TextEditingController> _controllers = List.generate(
    _otpLength,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    _otpLength,
    (_) => FocusNode(),
  );

  bool _isArabic = true;
  int _secondsRemaining = _initialSeconds;
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() {
      _secondsRemaining = _initialSeconds;
    });
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 1) {
        timer.cancel();
        if (mounted) {
          setState(() => _secondsRemaining = 0);
        }
      } else {
        if (mounted) {
          setState(() => _secondsRemaining--);
        }
      }
    });
  }

  String get _formattedTimer {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  String get _enteredCode =>
      _controllers.map((controller) => controller.text).join();

  void _toggleLanguage() {
    setState(() {
      _isArabic = !_isArabic;
    });
  }

  void _onDigitChanged(int index, String value) {
    if (value.isNotEmpty) {
      if (index < _otpLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  void _onResendCode() {
    if (_secondsRemaining > 0) return;

    for (final controller in _controllers) {
      controller.clear();
    }
    _focusNodes.first.requestFocus();
    _startResendTimer();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Verification code resent to ${widget.email}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
void _verifyCode() {
  final code = _enteredCode;
  if (code.length < _otpLength) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter the 4-digit verification code'),
        duration: Duration(seconds: 2),
      ),
    );
    return;
  }

  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => const NewPasswordPage(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemeConstants.backgroundWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppThemeConstants.horizontalPadding,
            vertical: AppThemeConstants.spacingMedium,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // الشريط العلوي: زر رجوع يساراً وزر اللغة يميناً
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _BackCircleButton(
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  _LanguagePillButton(
                    label: _isArabic ? 'عربي' : 'English',
                    onTap: _toggleLanguage,
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // العنوان الرئيسي والنص التوضيبي
              const Text(
                'Verification Code',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppThemeConstants.navyBlue,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Enter the 4-digit code sent to\n${widget.email}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  height: 1.45,
                  color: AppThemeConstants.subtitleGrey,
                ),
              ),
              const SizedBox(height: 36),

              // مربعات رمز التحقق الأربعة
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  _otpLength,
                  (index) => _OtpDigitBox(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    onChanged: (value) => _onDigitChanged(index, value),
                  ),
                ),
              ),
              const SizedBox(height: 36),

              // زر Verify الأساسي
              SizedBox(
                height: AppThemeConstants.buttonHeight,
                child: ElevatedButton(
                  onPressed: _verifyCode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppThemeConstants.royalBlue,
                    foregroundColor: AppThemeConstants.backgroundWhite,
                    elevation: 4,
                    shadowColor: AppThemeConstants.shadowColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppThemeConstants.buttonRadius,
                      ),
                    ),
                  ),
                  child: const Text(
                    'Verify',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // عداد إعادة الإرسال
              Center(
                child: _secondsRemaining > 0
                    ? Text(
                        'resend in $_formattedTimer',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppThemeConstants.subtitleGrey,
                        ),
                      )
                    : GestureDetector(
                        onTap: _onResendCode,
                        child: const Text(
                          'Resend code',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppThemeConstants.vibrantOrange,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpDigitBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpDigitBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final hasValue = controller.text.isNotEmpty;

    return Container(
      width: 64,
      height: 60,
      decoration: BoxDecoration(
        color: AppThemeConstants.backgroundWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: AppThemeConstants.shadowColor,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppThemeConstants.navyBlue,
        ),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: hasValue
                  ? AppThemeConstants.royalBlue
                  : AppThemeConstants.subtitleGrey.withValues(alpha: 0.3),
              width: hasValue ? 1.5 : 1.0,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppThemeConstants.royalBlue,
              width: 1.8,
            ),
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }
}

class _BackCircleButton extends StatelessWidget {
  final VoidCallback onTap;

  const _BackCircleButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppThemeConstants.backgroundWhite,
          border: Border.all(
            color: AppThemeConstants.royalBlue,
            width: 1.4,
          ),
        ),
        child: const Icon(
          Icons.chevron_left,
          color: AppThemeConstants.royalBlue,
          size: 22,
        ),
      ),
    );
  }
}

class _LanguagePillButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LanguagePillButton({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppThemeConstants.backgroundWhite,
      elevation: 3,
      shadowColor: AppThemeConstants.shadowColor,
      borderRadius: BorderRadius.circular(AppThemeConstants.langButtonRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppThemeConstants.langButtonRadius),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(AppThemeConstants.langButtonRadius),
            border: Border.all(
              color: AppThemeConstants.royalBlue.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppThemeConstants.royalBlue,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.language,
                size: 16,
                color: AppThemeConstants.royalBlue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}