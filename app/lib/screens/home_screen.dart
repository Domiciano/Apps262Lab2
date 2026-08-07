import 'package:flutter/material.dart';

/// PARTE 5 — Te toca a ti. Esta es la Screen que hostea las tres Pages.
///
/// Mockups: `mockups/06-home-inicio.png`, `07-home-playlist.png`,
/// `08-home-perfil.png`
///
/// Qué tiene que hacer:
///
/// 1. Ser un [StatefulWidget] con `int _indiceActual = 0`.
/// 2. Recibir el [PerfilMusical] con
///    `ModalRoute.of(context)!.settings.arguments as PerfilMusical`.
/// 3. En el `body`, mostrar la Page que corresponda al índice:
///    0 → [InicioPage], 1 → [PlaylistPage], 2 → [PerfilPage].
///    A las tres les pasas el perfil por el constructor.
/// 4. Un [BottomNavigationBar] con EXACTAMENTE 3 items:
///    "Inicio" (`Icons.home`), "Playlist" (`Icons.music_note`) y
///    "Perfil" (`Icons.person`), con `currentIndex: _indiceActual` y un
///    `onTap` que haga `setState`.
///    Usa `type: BottomNavigationBarType.fixed`, si no Flutter esconde las
///    etiquetas de los items inactivos.
///
/// ─────────────────────────────────────────────────────────────────────
/// PARTE 7 — Cuando llegues al editor de perfil, esta Screen también tiene
/// que guardar los cambios que vuelven de él. El truco es tener una variable
/// que empieza en null y le gana al argumento original cuando se llena:
///
///     PerfilMusical? _perfilEditado;
///
///     @override
///     Widget build(BuildContext context) {
///       final original =
///           ModalRoute.of(context)!.settings.arguments as PerfilMusical;
///       final perfil = _perfilEditado ?? original;
///       ...
///     }
///
/// Y el método que abre el editor y espera la respuesta:
///
///     Future<void> _editarPerfil(PerfilMusical perfil) async {
///       final actualizado = await Navigator.pushNamed<PerfilMusical>(
///         context, '/editar', arguments: perfil,
///       );
///       if (actualizado != null) {
///         setState(() => _perfilEditado = actualizado);
///       }
///     }
///
/// Ese método se lo pasas a [PerfilPage] en su parámetro `onEditar`.
/// ─────────────────────────────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Parte 5 — Home')),
    );
  }
}
