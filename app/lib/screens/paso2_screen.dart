import 'package:flutter/material.dart';

/// PARTE 2 — Te toca a ti. Guíate por `paso1_screen.dart`, que es el mismo
/// patrón: RECIBIR → COMPLETAR → EMPUJAR.
///
/// Mockup: `mockups/03-paso2.png`
///
/// Qué tiene que hacer:
///
/// 1. Recibir el [PerfilMusical] que manda el Paso 1, con
///    `ModalRoute.of(context)!.settings.arguments as PerfilMusical`.
/// 2. Mostrar un [EncabezadoPaso] con paso 2, título "¿Qué te mueve?" y
///    subtítulo "Con esto armamos tus recomendaciones".
/// 3. Un [CampoTexto] con etiqueta "Artista favorito" y pista "Bad Bunny".
/// 4. Debajo, un [Wrap] con `spacing: 12` y tres [BotonMood]: "Chill",
///    "Fiesta" y "Enfoque". (Un [Row] también sirve, pero en pantallas
///    angostas los tres botones no caben en una línea y se desborda.)
///    Solo uno puede estar seleccionado a la vez. Guarda cuál está elegido en
///    una variable del State y actualízala con `setState`.
/// 5. Un [BotonPrimario] "Continuar" que use `copyWith` para agregarle al
///    perfil el artista y el mood, y lo empuje a '/paso3'.
///
/// ⚠️ AVISO: cuando toques un botón de mood vas a ver que se borra el artista
/// que acababas de escribir. NO lo arregles todavía. Anota en qué momento
/// exacto pasa. Lo resolvemos en la Parte 8.
class Paso2Screen extends StatefulWidget {
  const Paso2Screen({super.key});

  @override
  State<Paso2Screen> createState() => _Paso2ScreenState();
}

class _Paso2ScreenState extends State<Paso2Screen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Parte 2 — Paso 2')),
    );
  }
}
