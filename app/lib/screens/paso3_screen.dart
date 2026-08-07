import 'package:flutter/material.dart';

/// PARTE 3 — Te toca a ti.
///
/// Mockup: `mockups/04-paso3.png`
///
/// Qué tiene que hacer:
///
/// 1. Recibir el [PerfilMusical] que manda el Paso 2.
/// 2. [EncabezadoPaso] con paso 3, título "Tu primera playlist" y subtítulo
///    "Dale un nombre y una portada".
/// 3. Un [CampoTexto] "Nombre de la playlist" (pista "Chill Vibes Songs").
/// 4. Un [CampoTexto] "URL de la portada"
///    (pista "https://picsum.photos/300", icono `Icons.link`).
/// 5. Un [BotonSecundario] "Previsualizar" que muestre esa imagen en una
///    [PortadaPlaylist] de tamaño 180, centrada. Para que la portada cambie
///    necesitas guardar la URL en una variable del State y llamar `setState`.
/// 6. Un [BotonPrimario] "Continuar" que agregue con `copyWith` el nombre y la
///    portada al perfil, y lo empuje a '/resumen'.
///
/// Si la URL no carga, [PortadaPlaylist] ya muestra un icono de nota musical
/// en vez de reventar: no tienes que manejar el error.
class Paso3Screen extends StatefulWidget {
  const Paso3Screen({super.key});

  @override
  State<Paso3Screen> createState() => _Paso3ScreenState();
}

class _Paso3ScreenState extends State<Paso3Screen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Parte 3 — Paso 3')),
    );
  }
}
