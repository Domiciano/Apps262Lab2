import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/info_row.dart';
import '../widgets/primary_button.dart';

/// End of the onboarding: shows everything that was collected and enters
/// the app.
///
/// `pushNamed` is not used here. The onboarding is over and the user should
/// not be able to go back to it, so the whole history is wiped with
/// `pushNamedAndRemoveUntil`. That is why the main screen has no back arrow.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  void _start(BuildContext context, MusicProfile profile) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/main',
      // Always returning false removes every previous route.
      (Route<dynamic> route) => false,
      arguments: profile,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = ModalRoute.of(context)!.settings.arguments as MusicProfile;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: AppColors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.black, size: 32),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Así te vamos a conocer',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Puedes cambiar esto después en tu perfil',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 32),
              InfoRow(label: 'Correo', value: profile.email),
              InfoRow(label: 'Nombre', value: profile.name),
              InfoRow(label: 'Usuario', value: '@${profile.username}'),
              InfoRow(
                label: 'Artista favorito',
                value: profile.favoriteArtist,
              ),
              InfoRow(label: 'Mood', value: profile.mood),
              InfoRow(label: 'Playlist', value: profile.playlistName),
              const SizedBox(height: 40),
              PrimaryButton(
                text: 'Empezar a escuchar',
                onPressed: () => _start(context, profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
