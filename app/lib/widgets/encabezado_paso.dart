import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Encabezado de cada paso del onboarding: el chip verde "PASO X DE 3",
/// el título grande y el subtítulo gris.
class EncabezadoPaso extends StatelessWidget {
  const EncabezadoPaso({
    super.key,
    required this.paso,
    required this.titulo,
    required this.subtitulo,
  });

  final int paso;
  final String titulo;
  final String subtitulo;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: const BoxDecoration(
            color: AppColors.verde,
            borderRadius: BorderRadius.all(Radius.circular(999)),
          ),
          child: Text(
            'PASO $paso DE 3',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          titulo,
          style: const TextStyle(
            color: AppColors.textoPrincipal,
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitulo,
          style: const TextStyle(
            color: AppColors.textoSecundario,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
