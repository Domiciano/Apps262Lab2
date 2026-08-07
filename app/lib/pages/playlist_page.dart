import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../widgets/info_row.dart';
import '../widgets/playlist_hero.dart';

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
          // No title here: the top bar of MainScreen already shows it.
          const SizedBox(height: 16),
          PlaylistHero(
            name: profile.playlistName,
            mood: profile.mood,
            coverUrl: profile.coverUrl,
          ),
          const SizedBox(height: 32),
          InfoRow(label: 'Creada por', value: '@${profile.username}'),
          InfoRow(label: 'Inspirada en', value: profile.favoriteArtist),
        ],
      ),
    );
  }
}
