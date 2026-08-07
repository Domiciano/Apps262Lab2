import 'package:flutter/material.dart';

import '../components/info_row.dart';
import '../components/profile_header.dart';
import '../components/secondary_button.dart';
import '../models/music_profile.dart';

/// Page of the Perfil tab.
class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.profile,
    required this.onEdit,
    required this.onSignOut,
  });

  final MusicProfile profile;

  final Function() onEdit;

  final Function() onSignOut;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 32),
          ProfileHeader(name: profile.name, username: profile.username),
          const SizedBox(height: 32),
          InfoRow(label: 'Correo', value: profile.email),
          InfoRow(label: 'Artista favorito', value: profile.favoriteArtist),
          InfoRow(label: 'Mood', value: profile.mood),
          InfoRow(label: 'Playlist', value: profile.playlistName),
          const SizedBox(height: 32),
          SecondaryButton(
            text: 'Editar perfil',
            onPressed: onEdit,
            fullWidth: true,
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            text: 'Cerrar sesión',
            onPressed: onSignOut,
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}
