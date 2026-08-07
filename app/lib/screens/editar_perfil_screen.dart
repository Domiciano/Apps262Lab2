import 'package:flutter/material.dart';

import '../models/perfil_musical.dart';
import '../widgets/boton_primario.dart';
import '../widgets/campo_texto.dart';

/// La única pantalla que DEVUELVE un dato.
///
/// Recibe el perfil actual como argumento y, al guardar, se cierra pasándole
/// el perfil actualizado a quien la abrió, con `Navigator.pop(context, valor)`.
/// Del otro lado, [HomeScreen] lo está esperando con `await`.
class EditarPerfilScreen extends StatefulWidget {
  const EditarPerfilScreen({super.key});

  @override
  State<EditarPerfilScreen> createState() => _EditarPerfilScreenState();
}

class _EditarPerfilScreenState extends State<EditarPerfilScreen> {
  String _nombre = '';
  String _username = '';

  void _guardar(PerfilMusical perfil) {
    // Lo que el usuario deje en blanco se queda como estaba.
    final actualizado = perfil.copyWith(
      nombre: _nombre.isEmpty ? perfil.nombre : _nombre,
      username: _username.isEmpty ? perfil.username : _username,
    );

    // El segundo parámetro de pop es el valor de retorno.
    Navigator.pop(context, actualizado);
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ModalRoute.of(context)!.settings.arguments as PerfilMusical;

    return Scaffold(
      appBar: AppBar(title: const Text('Editar perfil')),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CampoTexto(
                etiqueta: 'Nombre completo',
                pista: perfil.nombre,
                onChanged: (valor) => _nombre = valor,
              ),
              CampoTexto(
                etiqueta: 'Nombre de usuario',
                pista: perfil.username,
                icono: Icons.alternate_email,
                onChanged: (valor) => _username = valor,
              ),
              const Spacer(),
              BotonPrimario(
                texto: 'Guardar',
                onPressed: () => _guardar(perfil),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
