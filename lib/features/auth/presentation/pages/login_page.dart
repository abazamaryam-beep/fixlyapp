import 'package:flutter/material.dart';
import 'package:fixly_app/core/constants/app_theme_constants.dart';
import 'package:fixly_app/core/widgets/custom_text_field.dart';
import 'package:fixly_app/features/admin/presentation/pages/admin_home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isArabic = true;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _toggleLanguage() {
    setState(() {
      _isArabic = !_isArabic;
    });
  }

  void _submitLogin() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const AdminHomePage(),
      ),
    );
  }

  void _onForgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('الانتقال إلى استعادة كلمة المرور')),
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
                Align(
                  alignment: Alignment.centerRight,
                  child: _LanguagePillButton(
                    label: _isArabic ? 'عربي' : 'English',
                    onTap: _toggleLanguage,
                  ),
                ),
                const SizedBox(height: 28),

                const Text(
                  'Log in',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: AppThemeConstants.navyBlue,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Welcome back! Log in to continue',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppThemeConstants.subtitleGrey,
                  ),
                ),
                const SizedBox(height: 28),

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
                const SizedBox(height: 16),

                // حقل كلمة المرور
                CustomTextField(
                  label: 'Password',
                  prefixIcon: Icons.lock_outline,
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: AppThemeConstants.subtitleGrey,
                    ),
                    onPressed: () => setState(
                      () => _obscurePassword = !_obscurePassword,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),

                // رابط Forgot password?
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _onForgotPassword,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 24),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppThemeConstants.vibrantOrange,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // زر Log in الأساسي
                SizedBox(
                  height: AppThemeConstants.buttonHeight,
                  child: ElevatedButton(
                    onPressed: _submitLogin,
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
                      'Log in',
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