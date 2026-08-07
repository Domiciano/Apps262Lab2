import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../pages/inicio_page.dart';
import '../pages/perfil_page.dart';
import '../pages/playlist_page.dart';
import '../theme/app_theme.dart';

/// La Screen principal. Es la única que tiene [BottomNavigationBar], y hostea
/// las tres Pages en su `body`.
///
/// Cambiar de tab NO es navegar: no hay `Navigator` de por medio, solo cambia
/// `_indiceActual` y se redibuja el `body`. Por eso el Scaffold, la AppBar y
/// la barra inferior se quedan quietos.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _indiceActual = 0;

  /// Empieza en null y le gana al perfil original cuando el usuario edita.
  /// Así no hace falta ningún método del ciclo de vida para "copiar" el
  /// argumento una sola vez.
  PerfilMusical? _perfilEditado;

  /// Abre el editor y ESPERA el perfil que devuelva.
  Future<void> _editarPerfil(PerfilMusical perfil) async {
    // Ojo: acá NO se puede escribir `pushNamed<PerfilMusical>(...)`. Las rutas
    // registradas en la tabla `routes` de MaterialApp producen un
    // MaterialPageRoute<dynamic>, y ese tipo no se deja convertir a
    // Route<PerfilMusical?>. Se pide sin tipo y se le hace cast al resultado,
    // igual que con `arguments`.
    final resultado = await Navigator.pushNamed(
      context,
      '/editar',
      arguments: perfil,
    );

    if (!mounted) return;

    // Si el usuario se devolvió con la flecha en vez de guardar, llega null.
    if (resultado != null) {
      setState(() => _perfilEditado = resultado as PerfilMusical);
    }
  }

  @override
  Widget build(BuildContext context) {
    final original = ModalRoute.of(context)!.settings.arguments as PerfilMusical;
    final perfil = _perfilEditado ?? original;

    final paginas = [
      InicioPage(perfil: perfil),
      PlaylistPage(perfil: perfil),
      PerfilPage(perfil: perfil, onEditar: () => _editarPerfil(perfil)),
    ];

    return Scaffold(
      body: SafeArea(child: paginas[_indiceActual]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        onTap: (indice) => setState(() => _indiceActual = indice),
        // Sin esto, Flutter esconde las etiquetas de los items inactivos.
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.fondo,
        selectedItemColor: AppColors.verde,
        unselectedItemColor: AppColors.textoSecundario,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.music_note),
            label: 'Playlist',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
