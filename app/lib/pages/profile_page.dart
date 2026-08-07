import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// PART 6 — Your turn. Use `home_page.dart` as a guide.
///
/// Mockup: `mockups/08-home-perfil.png`
///
/// Remember this is a PAGE: NO [Scaffold].
/// Its root is a [SingleChildScrollView].
///
/// What it has to show:
///
/// 1. A [ProfileHeader] with `profile.name` and `profile.username`.
/// 2. Four [InfoRow]: "Correo", "Artista favorito", "Mood" and "Playlist".
/// 3. A [SecondaryButton] "Editar perfil" with `fullWidth: true`, whose
///    `onPressed` is [onEdit].
/// 4. Below it, another [SecondaryButton] "Cerrar sesión" with
///    `fullWidth: true`, whose `onPressed` is [onSignOut].
///
/// Notice this Page does NOT navigate on its own: it receives [onEdit] and
/// [onSignOut] and calls them. The one that navigates is [MainScreen],
/// because it is the one holding the `setState` the change needs (Part 7).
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
    return const Center(child: Text('TODO Part 6 — Profile'));
  }
}
