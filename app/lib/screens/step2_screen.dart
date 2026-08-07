import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/labeled_text_field.dart';
import '../widgets/mood_button.dart';
import '../widgets/primary_button.dart';
import '../widgets/step_header.dart';

/// Onboarding step 2: favorite artist and mood.
///
/// Same pattern as step 1: RECEIVE → COMPLETE → PUSH. The difference is that
/// the profile already exists here, so instead of building it from scratch we
/// add fields to it with `copyWith`.
///
/// It is a [StatefulWidget] because the mood buttons need `setState` to
/// repaint when the selected one changes.
class Step2Screen extends StatefulWidget {
  const Step2Screen({super.key});

  @override
  State<Step2Screen> createState() => _Step2ScreenState();
}

class _Step2ScreenState extends State<Step2Screen> {
  String _artist = '';
  String _mood = '';

  void _selectMood(String mood) {
    setState(() => _mood = mood);
  }

  void _goToNextStep(MusicProfile profile) {
    if (_artist.isEmpty || _mood.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe un artista y elige un mood')),
      );
      return;
    }

    final updated = profile.copyWith(
      favoriteArtist: _artist,
      mood: _mood,
    );

    Navigator.pushNamed(context, '/step3', arguments: updated);
  }

  @override
  Widget build(BuildContext context) {
    final profile = ModalRoute.of(context)!.settings.arguments as MusicProfile;

    return Scaffold(
      appBar: AppBar(),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const StepHeader(
                step: 2,
                title: '¿Qué te mueve?',
                subtitle: 'Con esto armamos tus recomendaciones',
              ),
              const SizedBox(height: 40),
              LabeledTextField(
                label: 'Artista favorito',
                hint: 'Bad Bunny',
                onChanged: (value) => _artist = value,
              ),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Tu mood',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  MoodButton(
                    text: 'Chill',
                    isSelected: _mood == 'Chill',
                    onPressed: () => _selectMood('Chill'),
                  ),
                  MoodButton(
                    text: 'Fiesta',
                    isSelected: _mood == 'Fiesta',
                    onPressed: () => _selectMood('Fiesta'),
                  ),
                  MoodButton(
                    text: 'Enfoque',
                    isSelected: _mood == 'Enfoque',
                    onPressed: () => _selectMood('Enfoque'),
                  ),
                ],
              ),
              const Spacer(),
              PrimaryButton(
                text: 'Continuar',
                onPressed: () => _goToNextStep(profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
