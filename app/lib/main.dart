import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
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

      // ══════════════════════════════════════════════════════════════
      // PART 1 — Register the application routes here.
      //
      // Replace `home:` with `initialRoute:` and `routes:`. Remember that
      // when you use `routes` you do NOT declare `home`, and the '/' route
      // is the initial screen.
      //
      //   '/'             -> LoginScreen()
      //   '/step1'        -> Step1Screen()
      //   '/step2'        -> Step2Screen()
      //   '/step3'        -> Step3Screen()
      //   '/summary'      -> SummaryScreen()
      //   '/main'         -> MainScreen()
      //   '/edit-profile' -> EditProfileScreen()
      //
      // Until you do this, the login "Entrar" button will fail: it is
      // trying to navigate to a route that does not exist yet.
      // ══════════════════════════════════════════════════════════════
      home: const LoginScreen(),
    );
  }
}
