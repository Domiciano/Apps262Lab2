import 'package:flutter/material.dart';

/// PART 2 — Your turn. Use `step1_screen.dart` as a guide: it is the same
/// pattern, RECEIVE → COMPLETE → PUSH.
///
/// Mockup: `mockups/03-paso2.png`
///
/// What it has to do:
///
/// 1. Receive the [MusicProfile] sent by step 1, with
///    `ModalRoute.of(context)!.settings.arguments as MusicProfile`.
/// 2. Show a [StepHeader] with step 2, title "¿Qué te mueve?" and subtitle
///    "Con esto armamos tus recomendaciones".
/// 3. A [LabeledTextField] with label "Artista favorito" and hint "Bad Bunny".
/// 4. Below it, a [Wrap] with `spacing: 12` holding three [MoodButton]:
///    "Chill", "Fiesta" and "Enfoque". (A [Row] also works, but on narrow
///    screens the three buttons do not fit on one line and it overflows.)
///    Only one can be selected at a time. Keep the selected one in a State
///    field and update it with `setState`.
/// 5. A [PrimaryButton] "Continuar" that uses `copyWith` to add the artist
///    and the mood to the profile, and pushes it to '/step3'.
///
/// ⚠️ HEADS UP: when you tap a mood button you will see the artist you had
/// just typed get wiped. DO NOT fix it yet. Write down exactly when it
/// happens. We solve it in Part 8.
class Step2Screen extends StatefulWidget {
  const Step2Screen({super.key});

  @override
  State<Step2Screen> createState() => _Step2ScreenState();
}

class _Step2ScreenState extends State<Step2Screen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Part 2 — Step 2')),
    );
  }
}
