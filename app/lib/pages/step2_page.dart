import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// PART 2 — Your turn. Use `step1_page.dart` as a guide: it is the same
/// pattern, RECEIVE → COMPLETE → REPORT BACK.
///
/// Mockup: `mockups/03-paso2.png`
///
/// Remember this is a PAGE: NO [Scaffold] and no AppBar. Those belong to
/// [OnboardingScreen], the Screen hosting it.
///
/// What it has to do:
///
/// 1. Show a [StepHeader] with step 2, title "¿Qué te mueve?" and subtitle
///    "Con esto armamos tus recomendaciones".
/// 2. A [LabeledTextField] with label "Artista favorito" and hint "Bad Bunny".
/// 3. Below it, a [Wrap] with `spacing: 12` holding three [MoodButton]:
///    "Chill", "Fiesta" and "Enfoque". (A [Row] also works, but on narrow
///    screens the three buttons do not fit on one line and it overflows.)
///    Only one can be selected at a time. Keep the selected one in a State
///    field and update it with `setState`.
/// 4. A [PrimaryButton] "Continuar" that adds the artist and the mood to
///    `widget.profile` with `copyWith` and hands the result to
///    `widget.onContinue`.
///
/// ⚠️ HEADS UP: when you tap a mood button you will see the artist you had
/// just typed get wiped. DO NOT fix it yet. Write down exactly when it
/// happens. We solve it in Part 8.
class Step2Page extends StatefulWidget {
  const Step2Page({
    super.key,
    required this.profile,
    required this.onContinue,
  });

  /// The profile as it comes from the host Screen.
  final MusicProfile profile;

  /// Called with the completed profile when the user presses "Continuar".
  final ValueChanged<MusicProfile> onContinue;

  @override
  State<Step2Page> createState() => _Step2PageState();
}

class _Step2PageState extends State<Step2Page> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO Part 2 — Step 2'));
  }
}
