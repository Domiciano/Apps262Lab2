import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/boton_primario.dart';
import '../widgets/campo_texto.dart';

/// PANTALLA DE EJEMPLO — ya está resuelta. Léela con calma antes de empezar.
///
/// Fíjate en tres cosas:
///
/// 1. Es una Screen: su widget raíz es un [Scaffold].
/// 2. Guarda lo que escribe el usuario en campos simples (`_correo`, `_clave`).
///    El `TextEditingController` no aparece por ningún lado: de eso se encarga
///    el componente [CampoTexto].
/// 3. Al entrar, manda el correo a la siguiente pantalla con `arguments`.
///    Ese String es el primer dato del onboarding.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _correo = '';
  String _clave = '';

  void _entrar() {
    // Cualquier contraseña sirve: esto es una práctica, no hay backend.
    if (_correo.isEmpty || _clave.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe tu correo y tu contraseña')),
      );
      return;
    }

    // Le pasamos el correo al Paso 1 como argumento.
    Navigator.pushNamed(context, '/paso1', arguments: _correo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 80),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: AppColors.verde,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.music_note,
                    color: Colors.black,
                    size: 36,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Icesi Beats',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textoPrincipal,
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Tu música, a tu manera',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textoSecundario,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 48),
              CampoTexto(
                etiqueta: 'Correo',
                pista: 'tunombre@icesi.edu.co',
                onChanged: (valor) => _correo = valor,
              ),
              CampoTexto(
                etiqueta: 'Contraseña',
                pista: '••••••••',
                esClave: true,
                onChanged: (valor) => _clave = valor,
              ),
              const SizedBox(height: 12),
              BotonPrimario(texto: 'Entrar', onPressed: _entrar),
              const SizedBox(height: 16),
              const Text(
                '¿Olvidaste tu contraseña?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textoSecundario,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
