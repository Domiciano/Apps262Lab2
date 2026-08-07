import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const IcesiBeatsApp());
}

class IcesiBeatsApp extends StatelessWidget {
  const IcesiBeatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Icesi Beats',
      debugShowCheckedModeBanner: false,
      theme: construirTema(),

      // ══════════════════════════════════════════════════════════════
      // PARTE 1 — Registra acá las rutas de la aplicación.
      //
      // Reemplaza `home:` por `initialRoute:` y `routes:`. Recuerda que
      // cuando usas `routes`, NO se declara `home`, y la ruta '/' es la
      // pantalla inicial.
      //
      //   '/'        → LoginScreen()
      //   '/paso1'   → Paso1Screen()
      //   '/paso2'   → Paso2Screen()
      //   '/paso3'   → Paso3Screen()
      //   '/resumen' → ResumenScreen()
      //   '/home'    → HomeScreen()
      //   '/editar'  → EditarPerfilScreen()
      //
      // Mientras no hagas esto, el botón "Entrar" del login va a fallar:
      // está intentando navegar a una ruta que todavía no existe.
      // ══════════════════════════════════════════════════════════════
      home: const LoginScreen(),
    );
  }
}
