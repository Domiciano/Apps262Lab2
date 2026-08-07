import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../widgets/labeled_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/step_header.dart';

/// EXAMPLE SCREEN — already solved. This is the template you will repeat in
/// steps 2 and 3.
///
/// The onboarding pattern is always the same:
///
///   1. RECEIVE whatever the previous screen sent, with
///      `ModalRoute.of(context)!.settings.arguments`.
///   2. COMPLETE that data with what the user types here.
///   3. PUSH the result to the next screen through `arguments`.
///
/// Here the incoming argument is a String (the email), because it is the first
/// time. From now on it will always be a [MusicProfile].
class Step1Screen extends StatefulWidget {
  const Step1Screen({super.key});

  @override
  State<Step1Screen> createState() => _Step1ScreenState();
}

class _Step1ScreenState extends State<Step1Screen> {
  String _name = '';
  String _username = '';

  void _goToNextStep(String email) {
    if (_name.isEmpty || _username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa los dos campos')),
      );
      return;
    }

    // 2. With the incoming email plus what the user typed, we build the
    //    profile that will travel through the whole onboarding.
    final profile = MusicProfile(
      email: email,
      name: _name,
      username: _username,
    );

    // 3. Push it to step 2.
    Navigator.pushNamed(context, '/step2', arguments: profile);
  }

  @override
  Widget build(BuildContext context) {
    // 1. What the login sent. It needs a cast because `arguments` is Object?.
    final email = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(),
      // With the Spacer below, the keyboard would overflow the Column.
      // This keeps the layout still when the keyboard shows up.
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const StepHeader(
                step: 1,
                title: '¿Cómo te llamas?',
                subtitle: 'Así sabremos cómo saludarte',
              ),
              const SizedBox(height: 40),
              LabeledTextField(
                label: 'Nombre completo',
                hint: 'María Alejandra Zamudio',
                onChanged: (value) => _name = value,
              ),
              LabeledTextField(
                label: 'Nombre de usuario',
                hint: 'alejandra.zamudio',
                icon: Icons.alternate_email,
                onChanged: (value) => _username = value,
              ),
              const Spacer(),
              PrimaryButton(
                text: 'Continuar',
                onPressed: () => _goToNextStep(email),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
