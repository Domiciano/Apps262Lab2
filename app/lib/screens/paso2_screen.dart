import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../theme/app_theme.dart';
import '../widgets/boton_mood.dart';
import '../widgets/boton_primario.dart';
import '../widgets/campo_texto.dart';
import '../widgets/encabezado_paso.dart';

/// Paso 2 del onboarding: artista favorito y mood.
///
/// Mismo patrón que el Paso 1: RECIBIR → COMPLETAR → EMPUJAR. La diferencia es
/// que acá el perfil ya existe, así que en vez de construirlo desde cero se le
/// agregan campos con `copyWith`.
///
/// Es [StatefulWidget] porque los botones de mood necesitan `setState` para
/// repintarse cuando cambia el seleccionado.
class Paso2Screen extends StatefulWidget {
  const Paso2Screen({super.key});

  @override
  State<Paso2Screen> createState() => _Paso2ScreenState();
}

class _Paso2ScreenState extends State<Paso2Screen> {
  String _artista = '';
  String _mood = '';

  void _elegirMood(String mood) {
    setState(() => _mood = mood);
  }

  void _continuar(PerfilMusical perfil) {
    if (_artista.isEmpty || _mood.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe un artista y elige un mood')),
      );
      return;
    }

    final actualizado = perfil.copyWith(
      artistaFavorito: _artista,
      mood: _mood,
    );

    Navigator.pushNamed(context, '/paso3', arguments: actualizado);
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ModalRoute.of(context)!.settings.arguments as PerfilMusical;

    return Scaffold(
      appBar: AppBar(),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const EncabezadoPaso(
                paso: 2,
                titulo: '¿Qué te mueve?',
                subtitulo: 'Con esto armamos tus recomendaciones',
              ),
              const SizedBox(height: 40),
              CampoTexto(
                etiqueta: 'Artista favorito',
                pista: 'Bad Bunny',
                onChanged: (valor) => _artista = valor,
              ),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Tu mood',
                  style: TextStyle(
                    color: AppColors.textoPrincipal,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  BotonMood(
                    texto: 'Chill',
                    seleccionado: _mood == 'Chill',
                    onPressed: () => _elegirMood('Chill'),
                  ),
                  BotonMood(
                    texto: 'Fiesta',
                    seleccionado: _mood == 'Fiesta',
                    onPressed: () => _elegirMood('Fiesta'),
                  ),
                  BotonMood(
                    texto: 'Enfoque',
                    seleccionado: _mood == 'Enfoque',
                    onPressed: () => _elegirMood('Enfoque'),
                  ),
                ],
              ),
              const Spacer(),
              BotonPrimario(
                texto: 'Continuar',
                onPressed: () => _continuar(perfil),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
