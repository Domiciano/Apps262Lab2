import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../widgets/boton_primario.dart';
import '../widgets/campo_texto.dart';
import '../widgets/encabezado_paso.dart';

/// PANTALLA DE EJEMPLO — ya está resuelta. Este es el molde que vas a repetir
/// en el Paso 2 y en el Paso 3.
///
/// El patrón del onboarding es siempre el mismo:
///
///   1. RECIBIR lo que trae la pantalla anterior, con
///      `ModalRoute.of(context)!.settings.arguments`.
///   2. COMPLETAR ese dato con lo que el usuario escribe acá.
///   3. EMPUJAR el resultado a la siguiente pantalla en `arguments`.
///
/// Acá el argumento que llega es un String (el correo), porque es la primera
/// vez. De aquí en adelante siempre va a ser un [PerfilMusical].
class Paso1Screen extends StatefulWidget {
  const Paso1Screen({super.key});

  @override
  State<Paso1Screen> createState() => _Paso1ScreenState();
}

class _Paso1ScreenState extends State<Paso1Screen> {
  String _nombre = '';
  String _username = '';

  void _continuar(String correo) {
    if (_nombre.isEmpty || _username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa los dos campos')),
      );
      return;
    }

    // 2. Con el correo que llegó y lo que escribió el usuario, armamos el
    //    perfil que va a viajar por todo el onboarding.
    final perfil = PerfilMusical(
      correo: correo,
      nombre: _nombre,
      username: _username,
    );

    // 3. Lo empujamos al Paso 2.
    Navigator.pushNamed(context, '/paso2', arguments: perfil);
  }

  @override
  Widget build(BuildContext context) {
    // 1. Lo que mandó el Login. Hay que hacerle cast porque `arguments` es
    //    de tipo Object?.
    final correo = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(),
      // Con el Spacer de abajo, si el teclado empujara el contenido la Column
      // se desbordaría. Con esto el layout no se mueve al abrir el teclado.
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const EncabezadoPaso(
                paso: 1,
                titulo: '¿Cómo te llamas?',
                subtitulo: 'Así sabremos cómo saludarte',
              ),
              const SizedBox(height: 40),
              CampoTexto(
                etiqueta: 'Nombre completo',
                pista: 'María Alejandra Zamudio',
                onChanged: (valor) => _nombre = valor,
              ),
              CampoTexto(
                etiqueta: 'Nombre de usuario',
                pista: 'alejandra.zamudio',
                icono: Icons.alternate_email,
                onChanged: (valor) => _username = valor,
              ),
              const Spacer(),
              BotonPrimario(
                texto: 'Continuar',
                onPressed: () => _continuar(correo),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
