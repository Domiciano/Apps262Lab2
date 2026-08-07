import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/info_row.dart';
import '../widgets/playlist_cover.dart';

/// Page of the "Playlist" tab. No [Scaffold]: MainScreen hosts it.
class PlaylistPage extends StatelessWidget {
  const PlaylistPage({super.key, required this.profile});

  final MusicProfile profile;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Tu playlist',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 32),
          Center(child: PlaylistCover(url: profile.coverUrl, size: 220)),
          const SizedBox(height: 24),
          Text(
            profile.playlistName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Playlist · ${profile.mood}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 32),
          InfoRow(label: 'Creada por', value: '@${profile.username}'),
          InfoRow(label: 'Inspirada en', value: profile.favoriteArtist),
        ],
      ),
    );
  }
}
