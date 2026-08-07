import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../theme/app_theme.dart';
import '../widgets/fila_dato.dart';
import '../widgets/portada_playlist.dart';

/// Page del tab "Playlist". Sin [Scaffold]: la hostea [HomeScreen].
class PlaylistPage extends StatelessWidget {
  const PlaylistPage({super.key, required this.perfil});

  final PerfilMusical perfil;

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
              color: AppColors.textoPrincipal,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 32),
          Center(
            child: PortadaPlaylist(url: perfil.portadaUrl, tamano: 220),
          ),
          const SizedBox(height: 24),
          Text(
            perfil.nombrePlaylist,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textoPrincipal,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Playlist · ${perfil.mood}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textoSecundario,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 32),
          FilaDato(etiqueta: 'Creada por', valor: '@${perfil.username}'),
          FilaDato(etiqueta: 'Inspirada en', valor: perfil.artistaFavorito),
        ],
      ),
    );
  }
}
