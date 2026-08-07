import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../theme/app_theme.dart';
import '../widgets/boton_primario.dart';
import '../widgets/fila_dato.dart';

/// Cierre del onboarding: muestra todo lo que se recolectó y entra a la app.
///
/// Acá no se usa `pushNamed`. El onboarding terminó y el usuario no debería
/// poder devolverse a él, así que se borra todo el historial con
/// `pushNamedAndRemoveUntil`. Por eso Home no tiene flecha de retroceso.
class ResumenScreen extends StatelessWidget {
  const ResumenScreen({super.key});

  void _empezar(BuildContext context, PerfilMusical perfil) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/home',
      // Devolver siempre false elimina todas las rutas anteriores.
      (Route<dynamic> route) => false,
      arguments: perfil,
    );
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
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: AppColors.verde,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.black, size: 32),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Así te vamos a conocer',
                style: TextStyle(
                  color: AppColors.textoPrincipal,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Puedes cambiar esto después en tu perfil',
                style: TextStyle(
                  color: AppColors.textoSecundario,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 32),
              FilaDato(etiqueta: 'Correo', valor: perfil.correo),
              FilaDato(etiqueta: 'Nombre', valor: perfil.nombre),
              FilaDato(etiqueta: 'Usuario', valor: '@${perfil.username}'),
              FilaDato(
                etiqueta: 'Artista favorito',
                valor: perfil.artistaFavorito,
              ),
              FilaDato(etiqueta: 'Mood', valor: perfil.mood),
              FilaDato(etiqueta: 'Playlist', valor: perfil.nombrePlaylist),
              const SizedBox(height: 40),
              BotonPrimario(
                texto: 'Empezar a escuchar',
                onPressed: () => _empezar(context, perfil),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
