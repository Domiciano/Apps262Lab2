import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// PART 3 — Your turn.
///
/// Mockup: `mockups/04-paso3.png`
///
/// Remember this is a PAGE: NO [Scaffold]. Its root is a
/// [SingleChildScrollView], because the content does not fit on a phone.
///
/// What it has to do:
///
/// 1. A [StepHeader] with step 3, title "Tu primera playlist" and subtitle
///    "Dale un nombre y una portada".
/// 2. A [LabeledTextField] "Nombre de la playlist" (hint "Chill Vibes Songs").
/// 3. A [LabeledTextField] "URL de la portada"
///    (hint "https://picsum.photos/300", icon `Icons.link`).
/// 4. A [SecondaryButton] "Previsualizar" that shows that image in a
///    [PlaylistCover] of size 180, centered. For the cover to change you need
///    to store the URL in a State field and call `setState`.
/// 5. A [PrimaryButton] "Continuar" that adds the name and the cover to
///    `widget.profile` with `copyWith` and hands the result to
///    `widget.onContinue`.
///
/// If the URL fails to load, [PlaylistCover] already falls back to a music
/// note icon instead of blowing up: you do not have to handle that error.
class Step3Page extends StatefulWidget {
  const Step3Page({
    super.key,
    required this.profile,
    required this.onContinue,
  });

  final MusicProfile profile;
  final ValueChanged<MusicProfile> onContinue;

  @override
  State<Step3Page> createState() => _Step3PageState();
}

class _Step3PageState extends State<Step3Page> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO Part 3 — Step 3'));
  }
}
