import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Cuadrado con la portada de una playlist.
///
/// Si [url] está vacía o la imagen no carga, muestra un icono de nota musical
/// en vez de reventar.
class PortadaPlaylist extends StatelessWidget {
  const PortadaPlaylist({super.key, this.url, this.tamano = 64});

  final String? url;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    final direccion = url ?? '';

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: tamano,
        height: tamano,
        child: direccion.isEmpty
            ? _placeholder()
            : Image.network(
                direccion,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _placeholder(),
              ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.campo,
      alignment: Alignment.center,
      child: Icon(
        Icons.music_note,
        color: AppColors.textoSecundario,
        size: tamano * 0.4,
      ),
    );
  }
}
