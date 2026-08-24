import 'package:flutter/material.dart';
import 'package:icesi_beats/screens/login_screen.dart';
import 'package:icesi_beats/screens/main_screen.dart';
import 'package:icesi_beats/screens/onboarding_screen.dart';

import 'screens/components_gallery_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const IcesiBeatsApp());
}

/// Application root and route table. TODO part 1.
class IcesiBeatsApp extends StatelessWidget {
  const IcesiBeatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Icesi Beats',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: '/login',
      //Screens
      routes: {
        '/login': (_) => LoginScreen(),
        '/onboarding': (_) => OnboardingScreen(),
        '/main': (_) => MainScreen(),
      },
    );
  }
}
