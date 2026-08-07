import 'package:flutter/material.dart';

import '../components/info_row.dart';
import '../components/playlist_hero.dart';
import '../models/music_profile.dart';

/// Page of the Playlist tab.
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
