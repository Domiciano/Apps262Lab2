import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// PART 6 — Your turn. Use `home_page.dart` as a guide.
///
/// Mockup: `mockups/07-home-playlist.png`
///
/// Remember this is a PAGE, not a Screen:
/// NO [Scaffold], no AppBar, no BottomNavigationBar.
/// Its root is a [SingleChildScrollView].
///
/// What it has to show:
///
/// 1. A [PlaylistHero] with `profile.playlistName`, `profile.mood` and
///    `profile.coverUrl`. It already draws the big cover, the name and the
///    "Playlist · mood" line, so you do not write any of that by hand.
/// 2. Two [InfoRow]: "Creada por" → "@${profile.username}" and
///    "Inspirada en" → `profile.favoriteArtist`.
///
/// No title here: the [AppTopBar] of [MainScreen] already shows "Tu playlist".
class PlaylistPage extends StatelessWidget {
  const PlaylistPage({super.key, required this.profile});

  final MusicProfile profile;

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO Part 6 — Playlist'));
  }
}
