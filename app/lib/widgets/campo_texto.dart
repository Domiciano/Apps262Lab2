import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Campo de texto con su etiqueta encima.
///
/// Es un [StatefulWidget] porque tiene que ser DUEÑO de su
/// [TextEditingController]:
///
/// - El controller vive en el [State], no dentro de `build()`. El State
///   sobrevive a las reconstrucciones del widget, así que el texto no se pierde
///   cuando el árbol se redibuja (por ejemplo, cuando la pantalla que lo
///   contiene llama a `setState`).
/// - Como el componente lo creó, el componente lo libera en [dispose]. Si no lo
///   hiciera, cada campo que desaparece dejaría memoria colgada.
///
///     CampoTexto(
///       etiqueta: 'Artista favorito',
///       pista: 'Bad Bunny',
///       onChanged: (valor) => _artista = valor,
///     )
class CampoTexto extends StatefulWidget {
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
  State<CampoTexto> createState() => _CampoTextoState();
}

class _CampoTextoState extends State<CampoTexto> {
  final _controlador = TextEditingController();

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.etiqueta,
            style: const TextStyle(
              color: AppColors.textoPrincipal,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controlador,
            onChanged: widget.onChanged,
            obscureText: widget.esClave,
            style: const TextStyle(
              color: AppColors.textoPrincipal,
              fontSize: 16,
            ),
            decoration: InputDecoration(
              hintText: widget.pista,
              hintStyle: const TextStyle(
                color: AppColors.textoSecundario,
                fontSize: 16,
              ),
              prefixIcon: widget.icono == null
                  ? null
                  : Icon(
                      widget.icono,
                      color: AppColors.textoSecundario,
                      size: 20,
                    ),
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
