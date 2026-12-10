import 'package:fixly_app/features/welcom/presentation/pages/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:fixly_app/core/constants/app_theme_constants.dart';
void main() {
  runApp(const FixlyApp());
}

class FixlyApp extends StatelessWidget {
  const FixlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fixly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppThemeConstants.backgroundWhite,
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }}