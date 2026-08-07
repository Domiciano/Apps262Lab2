import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'portada_playlist.dart';

/// Tarjeta horizontal con la portada, el nombre y el mood de una playlist.
class TarjetaPlaylist extends StatelessWidget {
  const TarjetaPlaylist({
    super.key,
    required this.nombre,
    required this.mood,
    this.portadaUrl,
  });

  final String nombre;
  final String mood;
  final String? portadaUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.superficie,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          PortadaPlaylist(url: portadaUrl, tamano: 64),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nombre.isEmpty ? 'Sin nombre' : nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textoPrincipal,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Playlist · ${mood.isEmpty ? 'Sin mood' : mood}',
                  style: const TextStyle(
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
