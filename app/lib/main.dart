import 'package:flutter/material.dart';

import 'screens/edit_profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_screen.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const IcesiBeatsApp());
}

class IcesiBeatsApp extends StatelessWidget {
  const IcesiBeatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Icesi Beats',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),

      // With `routes` you do NOT declare `home`. The '/' route is the initial
      // screen.
      //
      // There are only four routes because the three onboarding steps and the
      // summary are Pages, not Screens: OnboardingScreen hosts them and you
      // move between them by changing an index, not with the Navigator.
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/main': (context) => const MainScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
      },
    );
  }
}
