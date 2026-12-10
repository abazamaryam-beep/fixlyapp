import 'package:flutter/material.dart';
import 'package:fixly_app/core/constants/app_theme_constants.dart';
import 'package:fixly_app/core/widgets/custom_text_field.dart';

enum AccountRole { user, technician }

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  AccountRole _selectedRole = AccountRole.user;
  bool _isArabic = true;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _toggleLanguage() {
    setState(() {
      _isArabic = !_isArabic;
    });
  }

  void _submitSignUp() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final roleName =
        _selectedRole == AccountRole.user ? 'User' : 'Technician';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Signing up as $roleName...'),
        duration: const Duration(seconds: 2),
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
                const SizedBox(height: AppThemeConstants.spacingMedium),

                // العنوان الرئيسي
                const Text(
                  'Sign up',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppThemeConstants.navyBlue,
                  ),
                ),
                const SizedBox(height: AppThemeConstants.spacingMedium),

                const Text(
                  'I am a...',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppThemeConstants.subtitleGrey,
                  ),
                ),
                const SizedBox(height: AppThemeConstants.spacingSmall),
                Row(
                  children: [
                    Expanded(
                      child: _RoleSelectionCard(
                        title: 'User',
                        icon: Icons.person_outline,
                        isSelected: _selectedRole == AccountRole.user,
                        onTap: () => setState(
                          () => _selectedRole = AccountRole.user,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppThemeConstants.spacingMedium),
                    Expanded(
                      child: _RoleSelectionCard(
                        title: 'Technician',
                        icon: Icons.manage_accounts_outlined,
                        isSelected: _selectedRole == AccountRole.technician,
                        onTap: () => setState(
                          () => _selectedRole = AccountRole.technician,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppThemeConstants.spacingMedium),

                // الحقول الخمسة
                CustomTextField(
                  label: 'Full Name',
                  hintText: 'user name',
                  prefixIcon: Icons.person_outline,
                  controller: _fullNameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your full name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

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
                const SizedBox(height: 12),

                CustomTextField(
                  label: 'Phone Number',
                  hintText: '+962 7X XXX XXXX',
                  prefixIcon: Icons.phone_in_talk_outlined,
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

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
                      return 'Please enter a password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                CustomTextField(
                  label: 'Confirm Password',
                  prefixIcon: Icons.lock_outline,
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirmPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: AppThemeConstants.subtitleGrey,
                    ),
                    onPressed: () => setState(
                      () => _obscureConfirmPassword = !_obscureConfirmPassword,
                    ),
                  ),
                  validator: (value) {
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 22),

                SizedBox(
                  height: AppThemeConstants.buttonHeight,
                  child: ElevatedButton(
                    onPressed: _submitSignUp,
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
                      'sign up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppThemeConstants.spacingSmall),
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

class _RoleSelectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleSelectionCard({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 76,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppThemeConstants.backgroundWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected
                    ? AppThemeConstants.royalBlue
                    : AppThemeConstants.navyBlue.withValues(alpha: 0.45),
                width: isSelected ? 2.0 : 1.2,
              ),
              boxShadow: const [
                BoxShadow(
                  color: AppThemeConstants.shadowColor,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 38,
              color: isSelected
                  ? AppThemeConstants.royalBlue
                  : AppThemeConstants.navyBlue,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? AppThemeConstants.royalBlue
                : AppThemeConstants.subtitleGrey,
          ),
        ),
      ],
    );
  }
}