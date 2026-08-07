import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../widgets/labeled_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/step_header.dart';

/// EXAMPLE PAGE — already solved. This is the template you will repeat in
/// steps 2 and 3.
///
/// The pattern of every step is always the same:
///
///   1. RECEIVE the profile through the constructor.
///   2. COMPLETE it with what the user types here, using `copyWith`.
///   3. REPORT it back to the host Screen through [onContinue].
///
/// It is a Page, so it has NO [Scaffold] and no AppBar: those belong to
/// [OnboardingScreen], the Screen hosting it.
///
/// It is a [StatefulWidget] because it has to remember what the user is
/// typing while the page is on screen.
class Step1Page extends StatefulWidget {
  const Step1Page({
    super.key,
    required this.profile,
    required this.onContinue,
  });

  /// The profile as it comes from the host Screen.
  final MusicProfile profile;

  /// Called with the completed profile when the user presses "Continuar".
  final ValueChanged<MusicProfile> onContinue;

  @override
  State<Step1Page> createState() => _Step1PageState();
}

class _Step1PageState extends State<Step1Page> {
  String _name = '';
  String _username = '';

  void _continue() {
    if (_name.isEmpty || _username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa los dos campos')),
      );
      return;
    }

    // 2. Add this step's data to the profile that arrived.
    final updated = widget.profile.copyWith(
      name: _name,
      username: _username,
    );

    // 3. Hand it back to the Screen, which stores it and moves forward.
    widget.onContinue(updated);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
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
          PrimaryButton(text: 'Continuar', onPressed: _continue),
        ],
      ),
    );
  }
}
