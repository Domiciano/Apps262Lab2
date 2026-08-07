import 'package:flutter/material.dart';

import '../components/labeled_text_field.dart';
import '../components/primary_button.dart';
import '../models/music_profile.dart';

/// Profile editor. Returns the updated profile with pop.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String _name = '';
  String _username = '';

  void _save(MusicProfile profile) {
    final updated = profile.copyWith(
      name: _name.isEmpty ? profile.name : _name,
      username: _username.isEmpty ? profile.username : _username,
    );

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
