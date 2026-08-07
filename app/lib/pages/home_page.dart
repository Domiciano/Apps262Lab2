import 'package:flutter/material.dart';

import '../components/highlight_card.dart';
import '../components/playlist_card.dart';
import '../components/section_title.dart';
import '../models/music_profile.dart';
import '../theme/app_theme.dart';

/// Page of the Inicio tab.
class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.profile});

  final MusicProfile profile;

  @override
  Widget build(BuildContext context) {
    final firstName = profile.name.split(' ').first;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hola, $firstName',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tu mood de hoy: ${profile.mood}',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 32),
          const SectionTitle(text: 'Tu playlist'),
          const SizedBox(height: 12),
          PlaylistCard(
            name: profile.playlistName,
            mood: profile.mood,
            coverUrl: profile.coverUrl,
          ),
          const SizedBox(height: 32),
          const SectionTitle(text: 'Basado en tus gustos'),
          const SizedBox(height: 12),
          HighlightCard(
            title: 'Radio ${profile.favoriteArtist}',
            subtitle: 'Canciones parecidas a lo que te gusta',
          ),
        ],
      ),
    );
  }
}
