import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../widgets/boton_primario.dart';
import '../widgets/boton_secundario.dart';
import '../widgets/campo_texto.dart';
import '../widgets/encabezado_paso.dart';
import '../widgets/portada_playlist.dart';

/// Paso 3 del onboarding: nombre y portada de la primera playlist.
///
/// Es [StatefulWidget] por el botón "Previsualizar": para que la portada
/// cambie hay que guardar la URL en el State y llamar `setState`.
class Paso3Screen extends StatefulWidget {
  const Paso3Screen({super.key});

  @override
  State<Paso3Screen> createState() => _Paso3ScreenState();
}

class _Paso3ScreenState extends State<Paso3Screen> {
  String _nombre = '';
  String _url = '';

  /// La URL que se está mostrando en la vista previa. Es distinta de [_url]:
  /// solo se actualiza cuando el usuario presiona "Previsualizar".
  String _urlPrevisualizada = '';

  void _previsualizar() {
    setState(() => _urlPrevisualizada = _url);
  }

  void _continuar(PerfilMusical perfil) {
    if (_nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ponle un nombre a tu playlist')),
      );
      return;
    }

    final actualizado = perfil.copyWith(
      nombrePlaylist: _nombre,
      portadaUrl: _url,
    );

    Navigator.pushNamed(context, '/resumen', arguments: actualizado);
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ModalRoute.of(context)!.settings.arguments as PerfilMusical;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const EncabezadoPaso(
                paso: 3,
                titulo: 'Tu primera playlist',
                subtitulo: 'Dale un nombre y una portada',
              ),
              const SizedBox(height: 32),
              CampoTexto(
                etiqueta: 'Nombre de la playlist',
                pista: 'Chill Vibes Songs',
                onChanged: (valor) => _nombre = valor,
              ),
              CampoTexto(
                etiqueta: 'URL de la portada',
                pista: 'https://picsum.photos/300',
                icono: Icons.link,
                onChanged: (valor) => _url = valor,
              ),
              BotonSecundario(
                texto: 'Previsualizar',
                onPressed: _previsualizar,
              ),
              const SizedBox(height: 24),
              Center(
                child: PortadaPlaylist(url: _urlPrevisualizada, tamano: 180),
              ),
              const SizedBox(height: 32),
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
