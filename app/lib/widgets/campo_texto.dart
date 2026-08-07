import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Campo de texto con su etiqueta encima.
///
/// Se usa en todas las pantallas que piden datos. Tú no manejas el
/// `TextEditingController`: el componente lo maneja por dentro y te avisa del
/// valor por [onChanged].
///
///     CampoTexto(
///       etiqueta: 'Artista favorito',
///       pista: 'Bad Bunny',
///       onChanged: (valor) => _artista = valor,
///     )
class CampoTexto extends StatelessWidget {
  const CampoTexto({
    super.key,
    required this.etiqueta,
    required this.pista,
    required this.onChanged,
    this.esClave = false,
    this.icono,
  });

  /// Texto que va encima del campo.
  final String etiqueta;

  /// Texto gris que se ve cuando el campo está vacío.
  final String pista;

  /// Se llama con el valor completo cada vez que el usuario escribe.
  final ValueChanged<String> onChanged;

  /// Si es true, el texto se muestra en puntos (para contraseñas).
  final bool esClave;

  /// Icono opcional a la izquierda, dentro del campo.
  final IconData? icono;

  @override
  Widget build(BuildContext context) {
    final controlador = TextEditingController();

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            etiqueta,
            style: const TextStyle(
              color: AppColors.textoPrincipal,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controlador,
            onChanged: onChanged,
            obscureText: esClave,
            style: const TextStyle(
              color: AppColors.textoPrincipal,
              fontSize: 16,
            ),
            decoration: InputDecoration(
              hintText: pista,
              hintStyle: const TextStyle(
                color: AppColors.textoSecundario,
                fontSize: 16,
              ),
              prefixIcon: icono == null
                  ? null
                  : Icon(icono, color: AppColors.textoSecundario, size: 20),
              filled: true,
              fillColor: AppColors.campo,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 18,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
