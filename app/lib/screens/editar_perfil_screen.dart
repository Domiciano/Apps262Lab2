import 'package:flutter/material.dart';

/// PARTE 7 — Te toca a ti. Esta es la única pantalla que DEVUELVE un dato.
///
/// Visualmente es igual al Paso 1, pero con AppBar de título "Editar perfil"
/// y un botón "Guardar".
///
/// Qué tiene que hacer:
///
/// 1. Recibir el [PerfilMusical] actual con `ModalRoute`.
/// 2. Dos [CampoTexto]: "Nombre completo" y "Nombre de usuario", con los
///    valores actuales como pista.
/// 3. Un [BotonPrimario] "Guardar" que arme el perfil actualizado con
///    `copyWith` y lo DEVUELVA a la pantalla anterior:
///
///        Navigator.pop(context, perfilActualizado);
///
/// El segundo parámetro de `pop` es el valor de retorno. Del otro lado,
/// [HomeScreen] lo está esperando con `await`.
///
/// Ojo: si el usuario le da a la flecha de retroceso en vez de a "Guardar",
/// `pop` se llama sin valor y del otro lado llega `null`. Por eso Home
/// pregunta `if (actualizado != null)` antes de guardar nada.
class EditarPerfilScreen extends StatefulWidget {
  const EditarPerfilScreen({super.key});

  @override
  State<EditarPerfilScreen> createState() => _EditarPerfilScreenState();
}

class _EditarPerfilScreenState extends State<EditarPerfilScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Parte 7 — Editar perfil')),
    );
  }
}
