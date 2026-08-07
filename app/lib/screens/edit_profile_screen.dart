import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../widgets/labeled_text_field.dart';
import '../widgets/primary_button.dart';

/// The only screen that RETURNS a value.
///
/// It receives the current profile as an argument and, on save, closes itself
/// handing the updated profile back to whoever opened it, with
/// `Navigator.pop(context, value)`. On the other side, [MainScreen] is waiting
/// for it with `await`.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String _name = '';
  String _username = '';

  void _save(MusicProfile profile) {
    // Whatever the user leaves blank stays as it was.
    final updated = profile.copyWith(
      name: _name.isEmpty ? profile.name : _name,
      username: _username.isEmpty ? profile.username : _username,
    );

    // The second argument of pop is the return value.
    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    final profile = ModalRoute.of(context)!.settings.arguments as MusicProfile;

    return Scaffold(
      appBar: AppBar(title: const Text('Editar perfil')),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LabeledTextField(
                label: 'Nombre completo',
                hint: profile.name,
                onChanged: (value) => _name = value,
              ),
              LabeledTextField(
                label: 'Nombre de usuario',
                hint: profile.username,
                icon: Icons.alternate_email,
                onChanged: (value) => _username = value,
              ),
              const Spacer(),
              PrimaryButton(
                text: 'Guardar',
                onPressed: () => _save(profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
