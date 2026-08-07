import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../widgets/boton_secundario.dart';
import '../widgets/cabecera_perfil.dart';
import '../widgets/fila_dato.dart';

/// Page del tab "Perfil". Sin [Scaffold]: la hostea [HomeScreen].
///
/// Esta Page NO navega por su cuenta: recibe [onEditar] y lo llama. Quien
/// navega y guarda el resultado es [HomeScreen], porque es la que tiene el
/// `setState` que necesita el cambio.
class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, required this.perfil, required this.onEditar});

  final PerfilMusical perfil;

  /// Lo llama el botón "Editar perfil". Lo implementa [HomeScreen].
  final VoidCallback onEditar;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 32),
          CabeceraPerfil(nombre: perfil.nombre, username: perfil.username),
          const SizedBox(height: 32),
          FilaDato(etiqueta: 'Correo', valor: perfil.correo),
          FilaDato(
            etiqueta: 'Artista favorito',
            valor: perfil.artistaFavorito,
          ),
          FilaDato(etiqueta: 'Mood', valor: perfil.mood),
          FilaDato(etiqueta: 'Playlist', valor: perfil.nombrePlaylist),
          const SizedBox(height: 32),
          BotonSecundario(
            texto: 'Editar perfil',
            onPressed: onEditar,
            anchoCompleto: true,
          ),
        ],
      ),
    );
  }
}
