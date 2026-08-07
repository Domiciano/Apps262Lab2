import 'package:flutter/material.dart';

/// PART 3 — Your turn.
///
/// Mockup: `mockups/04-paso3.png`
///
/// What it has to do:
///
/// 1. Receive the [MusicProfile] sent by step 2.
/// 2. A [StepHeader] with step 3, title "Tu primera playlist" and subtitle
///    "Dale un nombre y una portada".
/// 3. A [LabeledTextField] "Nombre de la playlist" (hint "Chill Vibes Songs").
/// 4. A [LabeledTextField] "URL de la portada"
///    (hint "https://picsum.photos/300", icon `Icons.link`).
/// 5. A [SecondaryButton] "Previsualizar" that shows that image in a
///    [PlaylistCover] of size 180, centered. For the cover to change you need
///    to store the URL in a State field and call `setState`.
/// 6. A [PrimaryButton] "Continuar" that adds the name and the cover to the
///    profile with `copyWith`, and pushes it to '/summary'.
///
/// If the URL fails to load, [PlaylistCover] already falls back to a music
/// note icon instead of blowing up: you do not have to handle that error.
class Step3Screen extends StatefulWidget {
  const Step3Screen({super.key});

  @override
  State<Step3Screen> createState() => _Step3ScreenState();
}

class _Step3ScreenState extends State<Step3Screen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Part 3 — Step 3')),
    );
  }
}
