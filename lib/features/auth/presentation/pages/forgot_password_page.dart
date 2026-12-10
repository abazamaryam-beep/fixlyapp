import 'package:flutter/material.dart';
import 'package:fixly_app/core/constants/app_theme_constants.dart';
import 'package:fixly_app/core/widgets/custom_text_field.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isArabic = true;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _toggleLanguage() {
    setState(() {
      _isArabic = !_isArabic;
    });
  }

  void _sendVerificationCode() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final email = _emailController.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم إرسال طلب الاستعادة إلى: $email')),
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                const SizedBox(height: 24),

                const Text(
                  'Forget password ?',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppThemeConstants.navyBlue,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Enter your email and we will send a verification code',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                    color: AppThemeConstants.subtitleGrey,
                  ),
                ),
                const SizedBox(height: 32),

                Center(
                  child: Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppThemeConstants.royalBlue.withValues(alpha: 0.12),
                    ),
                    child: const Icon(
                      Icons.vpn_key_outlined,
                      size: 54,
                      color: AppThemeConstants.royalBlue,
                    ),
                  ),
                ),
                const SizedBox(height: 36),

                // حقل البريد الإلكتروني
                CustomTextField(
                  label: 'Email address',
                  hintText: 'name@example.com',
                  prefixIcon: Icons.email_outlined,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email address';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 28),

                // زر Send Verification Code الأساسي
                SizedBox(
                  height: AppThemeConstants.buttonHeight,
                  child: ElevatedButton(
                    onPressed: _sendVerificationCode,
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
                      'Send Verification Code',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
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