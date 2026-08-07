import 'package:flutter/material.dart';

/// PARTE 4 — Te toca a ti.
///
/// Mockup: `mockups/05-resumen.png`
///
/// Qué tiene que hacer:
///
/// 1. Recibir el [PerfilMusical] completo que manda el Paso 3.
/// 2. Un círculo verde de 64 con un check negro, el título
///    "Así te vamos a conocer" y el subtítulo
///    "Puedes cambiar esto después en tu perfil".
/// 3. Seis [FilaDato], una por cada campo del perfil: Correo, Nombre, Usuario,
///    Artista favorito, Mood y Playlist.
/// 4. Un [BotonPrimario] "Empezar a escuchar" que navegue a '/home'.
///
/// ⚠️ Acá NO se usa `pushNamed`. El onboarding terminó y el usuario no debería
/// poder devolverse a él, así que hay que BORRAR todo el historial:
///
///     Navigator.pushNamedAndRemoveUntil(
///       context,
///       '/home',
///       (Route<dynamic> route) => false,
///       arguments: perfil,
///     );
///
/// Cómo compruebas que quedó bien: al llegar a Home, la AppBar NO debe tener
/// flecha de retroceso, porque ya no hay nada debajo en la pila.
class ResumenScreen extends StatelessWidget {
  const ResumenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Parte 4 — Resumen')),
    );
  }
}
