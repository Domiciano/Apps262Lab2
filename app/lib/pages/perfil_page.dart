import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';

/// PARTE 6 — Te toca a ti. Guíate por `inicio_page.dart`.
///
/// Mockup: `mockups/08-home-perfil.png`
///
/// Recuerda que esto es una PAGE: NADA de [Scaffold].
/// Su raíz es un [SingleChildScrollView].
///
/// Qué tiene que mostrar:
///
/// 1. Una [CabeceraPerfil] con `perfil.nombre` y `perfil.username`.
/// 2. Cuatro [FilaDato]: "Correo", "Artista favorito", "Mood" y "Playlist".
/// 3. Un [BotonSecundario] "Editar perfil" con `anchoCompleto: true`, cuyo
///    `onPressed` sea [onEditar].
///
/// Fíjate que esta Page NO navega por su cuenta: recibe [onEditar] y lo llama.
/// Quien navega y guarda el resultado es [HomeScreen], porque es la que tiene
/// el `setState` que necesita el cambio (Parte 7).
class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, required this.perfil, required this.onEditar});

  final PerfilMusical perfil;

  /// Lo llama el botón "Editar perfil". Lo implementa [HomeScreen].
  final VoidCallback onEditar;

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO Parte 6 — Perfil'));
  }
}
