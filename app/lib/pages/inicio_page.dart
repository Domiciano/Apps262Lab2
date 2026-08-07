import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../theme/app_theme.dart';
import '../widgets/tarjeta_playlist.dart';
import '../widgets/titulo_seccion.dart';

/// PAGE DE EJEMPLO — ya está resuelta. Este es el molde de las otras dos Pages.
///
/// Una Page NO es una Screen:
///
/// - NO tiene [Scaffold], ni AppBar, ni BottomNavigationBar. Vive dentro del
///   `body` del Scaffold de la Screen que la hostea (acá, HomeScreen).
/// - Su widget raíz es un layout normal: [SingleChildScrollView] o [Column].
/// - No se navega hacia ella con Navigator: aparece cuando cambia el índice
///   del BottomNavigationBar.
/// - Recibe lo que necesita por el constructor, como cualquier componente.
class InicioPage extends StatelessWidget {
  const InicioPage({super.key, required this.perfil});

  final PerfilMusical perfil;

  @override
  Widget build(BuildContext context) {
    final primerNombre = perfil.nombre.split(' ').first;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hola, $primerNombre',
            style: const TextStyle(
              color: AppColors.textoPrincipal,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tu mood de hoy: ${perfil.mood}',
            style: const TextStyle(
              color: AppColors.textoSecundario,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 32),
          const TituloSeccion(texto: 'Tu playlist'),
          const SizedBox(height: 12),
          TarjetaPlaylist(
            nombre: perfil.nombrePlaylist,
            mood: perfil.mood,
            portadaUrl: perfil.portadaUrl,
          ),
          const SizedBox(height: 32),
          const TituloSeccion(texto: 'Basado en tus gustos'),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.superficie,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Radio ${perfil.artistaFavorito}',
                  style: const TextStyle(
                    color: AppColors.textoPrincipal,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Canciones parecidas a lo que te gusta',
                  style: TextStyle(
                    color: AppColors.textoSecundario,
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
