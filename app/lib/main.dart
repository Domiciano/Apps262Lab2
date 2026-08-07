import 'package:flutter/material.dart';

import 'screens/edit_profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_screen.dart';
import 'screens/step1_screen.dart';
import 'screens/step2_screen.dart';
import 'screens/step3_screen.dart';
import 'screens/summary_screen.dart';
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
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/step1': (context) => const Step1Screen(),
        '/step2': (context) => const Step2Screen(),
        '/step3': (context) => const Step3Screen(),
        '/summary': (context) => const SummaryScreen(),
        '/main': (context) => const MainScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
      },
    );
  }
}
