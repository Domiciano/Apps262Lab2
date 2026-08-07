import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// PART 4 — Your turn.
///
/// Mockup: `mockups/05-resumen.png`
///
/// Remember this is a PAGE: NO [Scaffold]. Its root is a
/// [SingleChildScrollView].
///
/// It can be a [StatelessWidget]: it has nothing to remember, it only paints
/// the profile it receives and reports the button press through [onStart].
///
/// What it has to show:
///
/// 1. A green 64px circle with a black check, the title
///    "Así te vamos a conocer" and the subtitle
///    "Puedes cambiar esto después en tu perfil".
/// 2. Six [InfoRow], one per profile field: Correo, Nombre, Usuario,
///    Artista favorito, Mood and Playlist.
/// 3. A [PrimaryButton] "Empezar a escuchar" whose `onPressed` is [onStart].
///
/// ⚠️ This Page does NOT navigate. Notice who does it: look at `_start` in
/// `onboarding_screen.dart`. The onboarding is over and the user should not
/// be able to go back to it, so the whole history is wiped with
/// `pushNamedAndRemoveUntil` and its `(route) => false`.
///
/// How you check it worked: when you land on the main screen, there must be
/// NO back arrow, because there is nothing below it in the stack.
class SummaryPage extends StatelessWidget {
  const SummaryPage({
    super.key,
    required this.profile,
    required this.onStart,
  });

  final MusicProfile profile;

  /// Called when the user presses "Empezar a escuchar".
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO Part 4 — Summary'));
  }
}
