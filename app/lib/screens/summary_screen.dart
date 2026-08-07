import 'package:flutter/material.dart';

/// PART 4 — Your turn.
///
/// Mockup: `mockups/05-resumen.png`
///
/// What it has to do:
///
/// 1. Receive the complete [MusicProfile] sent by step 3.
/// 2. A green 64px circle with a black check, the title
///    "Así te vamos a conocer" and the subtitle
///    "Puedes cambiar esto después en tu perfil".
/// 3. Six [InfoRow], one per profile field: Correo, Nombre, Usuario,
///    Artista favorito, Mood and Playlist.
/// 4. A [PrimaryButton] "Empezar a escuchar" that navigates to '/main'.
///
/// ⚠️ `pushNamed` is NOT used here. The onboarding is over and the user should
/// not be able to go back to it, so the whole history has to be WIPED:
///
///     Navigator.pushNamedAndRemoveUntil(
///       context,
///       '/main',
///       (Route<dynamic> route) => false,
///       arguments: profile,
///     );
///
/// How you check it worked: when you land on the main screen, the AppBar must
/// have NO back arrow, because there is nothing below it in the stack.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Part 4 — Summary')),
    );
  }
}
