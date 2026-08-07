import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Avatar circular con la inicial, el nombre y el @username. Centrado.
class CabeceraPerfil extends StatelessWidget {
  const CabeceraPerfil({
    super.key,
    required this.nombre,
    required this.username,
  });

  final String nombre;
  final String username;

  @override
  Widget build(BuildContext context) {
    final inicial = nombre.isEmpty ? '?' : nombre.trim()[0].toUpperCase();

    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: const BoxDecoration(
            color: AppColors.verde,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            inicial,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 40,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          nombre.isEmpty ? 'Sin nombre' : nombre,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textoPrincipal,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '@$username',
          style: const TextStyle(
            color: AppColors.textoSecundario,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
