import 'package:flutter/material.dart';
import 'package:profile_card_app/screens/profile_screen.dart';
import 'package:profile_card_app/theme/app_theme.dart';

void main() {
  runApp(const ProfileCardApp());
}

/// Root widget for the Profile Card application.
class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      themeMode: ThemeMode.light,
      home: const ProfileScreen(),
    );
  }
}
