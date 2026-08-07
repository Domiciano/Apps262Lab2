import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';

/// PARTE 6 — Te toca a ti. Guíate por `inicio_page.dart`.
///
/// Mockup: `mockups/07-home-playlist.png`
///
/// Recuerda que esto es una PAGE, no una Screen:
/// NADA de [Scaffold], ni AppBar, ni BottomNavigationBar.
/// Su raíz es un [SingleChildScrollView].
///
/// Qué tiene que mostrar:
///
/// 1. Título "Tu playlist" en blanco, 28, bold.
/// 2. Una [PortadaPlaylist] de tamaño 220, centrada, con `perfil.portadaUrl`.
/// 3. `perfil.nombrePlaylist` centrado en blanco 24 bold, y debajo
///    "Playlist · ${perfil.mood}" en gris.
/// 4. Dos [FilaDato]: "Creada por" → "@${perfil.username}" e
///    "Inspirada en" → `perfil.artistaFavorito`.
class PlaylistPage extends StatelessWidget {
  const PlaylistPage({super.key, required this.perfil});

  final PerfilMusical perfil;

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO Parte 6 — Playlist'));
  }
}
