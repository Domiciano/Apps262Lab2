import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Título de sección, alineado a la izquierda.
class TituloSeccion extends StatelessWidget {
  const TituloSeccion({super.key, required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        texto,
        style: const TextStyle(
          color: AppColors.textoPrincipal,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
