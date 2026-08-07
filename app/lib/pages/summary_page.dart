import 'package:flutter/material.dart';

import '../components/info_row.dart';
import '../components/primary_button.dart';
import '../models/music_profile.dart';
import '../theme/app_theme.dart';

/// Summary of everything collected in the onboarding.
class SummaryPage extends StatelessWidget {
  const SummaryPage({
    super.key,
    required this.profile,
    required this.onStart,
  });

  final MusicProfile profile;

  final Function() onStart;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
          InfoRow(label: 'Artista favorito', value: profile.favoriteArtist),
          InfoRow(label: 'Mood', value: profile.mood),
          InfoRow(label: 'Playlist', value: profile.playlistName),
          const SizedBox(height: 40),
          PrimaryButton(text: 'Empezar a escuchar', onPressed: onStart),
        ],
      ),
    );
  }
}
