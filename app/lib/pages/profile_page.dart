import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../widgets/info_row.dart';
import '../widgets/profile_header.dart';
import '../widgets/secondary_button.dart';

/// Page of the "Perfil" tab. No [Scaffold]: MainScreen hosts it.
///
/// This Page does NOT navigate on its own: it receives [onEdit] and
/// [onSignOut] and calls them. The one that navigates is [MainScreen].
class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.profile,
    required this.onEdit,
    required this.onSignOut,
  });

  final MusicProfile profile;

  /// Called by the "Editar perfil" button. Implemented by [MainScreen].
  final VoidCallback onEdit;

  /// Called by the "Cerrar sesión" button. Implemented by [MainScreen].
  final VoidCallback onSignOut;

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
