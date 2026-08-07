import 'package:flutter/material.dart';

import '../components/labeled_text_field.dart';
import '../components/primary_button.dart';
import '../components/step_header.dart';
import '../models/music_profile.dart';

/// Onboarding step 1: name and username.
class Step1Page extends StatefulWidget {
  const Step1Page({
    super.key,
    required this.profile,
    required this.onContinue,
  });

  final MusicProfile profile;

  final Function(MusicProfile) onContinue;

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

    final updated = widget.profile.copyWith(
      name: _name,
      username: _username,
    );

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
