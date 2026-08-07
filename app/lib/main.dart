import 'package:flutter/material.dart';

import 'screens/editar_perfil_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/paso1_screen.dart';
import 'screens/paso2_screen.dart';
import 'screens/paso3_screen.dart';
import 'screens/resumen_screen.dart';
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

      // Con `routes` NO se declara `home`. La ruta '/' es la pantalla inicial.
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/paso1': (context) => const Paso1Screen(),
        '/paso2': (context) => const Paso2Screen(),
        '/paso3': (context) => const Paso3Screen(),
        '/resumen': (context) => const ResumenScreen(),
        '/home': (context) => const HomeScreen(),
        '/editar': (context) => const EditarPerfilScreen(),
      },
    );
  }
}
