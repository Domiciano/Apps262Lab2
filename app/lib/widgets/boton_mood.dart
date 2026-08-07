import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Botón de mood. Cambia de color según [seleccionado].
///
/// El componente NO decide cuál está seleccionado: eso lo maneja la pantalla
/// que lo usa.
class BotonMood extends StatelessWidget {
  const BotonMood({
    super.key,
    required this.texto,
    required this.seleccionado,
    required this.onPressed,
  });

  final String texto;
  final bool seleccionado;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: seleccionado ? AppColors.verde : AppColors.campo,
          foregroundColor:
              seleccionado ? Colors.black : AppColors.textoPrincipal,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Text(
          texto,
          style: TextStyle(
            fontSize: 14,
            fontWeight: seleccionado ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
