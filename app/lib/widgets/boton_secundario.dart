import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Botón con borde y fondo transparente. Para acciones de menor peso.
class BotonSecundario extends StatelessWidget {
  const BotonSecundario({
    super.key,
    required this.texto,
    required this.onPressed,
    this.anchoCompleto = false,
  });

  final String texto;
  final VoidCallback onPressed;

  /// Si es false ocupa solo lo que necesita el texto.
  final bool anchoCompleto;

  @override
  Widget build(BuildContext context) {
    final boton = SizedBox(
      height: 44,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textoPrincipal,
          side: const BorderSide(color: AppColors.borde),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Text(
          texto,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );

    if (anchoCompleto) {
      return SizedBox(width: double.infinity, child: boton);
    }
    return Align(alignment: Alignment.centerLeft, child: boton);
  }
}
