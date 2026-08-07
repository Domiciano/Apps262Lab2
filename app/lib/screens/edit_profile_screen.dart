import 'package:flutter/material.dart';

/// PART 7 — Your turn. This is the only screen that RETURNS a value.
///
/// Visually it is the same as step 1, but with an AppBar titled
/// "Editar perfil" and a "Guardar" button.
///
/// What it has to do:
///
/// 1. Receive the current [MusicProfile] with `ModalRoute`.
/// 2. Two [LabeledTextField]: "Nombre completo" and "Nombre de usuario", using
///    the current values as hints.
/// 3. A [PrimaryButton] "Guardar" that builds the updated profile with
///    `copyWith` and RETURNS it to the previous screen:
///
///        Navigator.pop(context, updatedProfile);
///
/// The second argument of `pop` is the return value. On the other side,
/// [MainScreen] is waiting for it with `await`.
///
/// Careful: if the user taps the back arrow instead of "Guardar", `pop` is
/// called with no value and `null` arrives on the other side. That is why
/// MainScreen checks `if (result != null)` before storing anything.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Part 7 — Edit profile')),
    );
  }
}
