import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// Page of the Perfil tab. TODO part 6.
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
    return const Center(child: Text('TODO part 6'));
  }
}
