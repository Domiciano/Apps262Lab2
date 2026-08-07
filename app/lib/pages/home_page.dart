import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/playlist_card.dart';
import '../widgets/section_title.dart';

/// EXAMPLE PAGE — already solved. This is the template for the other two.
///
/// A Page is NOT a Screen:
///
/// - It has NO [Scaffold], no AppBar, no BottomNavigationBar. It lives inside
///   the `body` of the Scaffold of the Screen hosting it (here, MainScreen).
/// - Its root widget is a regular layout: [SingleChildScrollView] or [Column].
/// - You never navigate to it with Navigator: it shows up when the
///   BottomNavigationBar index changes.
/// - It receives what it needs through its constructor, like any component.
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
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Radio ${profile.favoriteArtist}',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Canciones parecidas a lo que te gusta',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
