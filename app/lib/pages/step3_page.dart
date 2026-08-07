import 'package:flutter/material.dart';

import '../components/labeled_text_field.dart';
import '../components/playlist_cover.dart';
import '../components/primary_button.dart';
import '../components/secondary_button.dart';
import '../components/step_header.dart';
import '../models/music_profile.dart';

/// Onboarding step 3: playlist name and cover.
class Step3Page extends StatefulWidget {
  const Step3Page({
    super.key,
    required this.profile,
    required this.onContinue,
  });

  final MusicProfile profile;
  final Function(MusicProfile) onContinue;

  @override
  State<Step3Page> createState() => _Step3PageState();
}

class _Step3PageState extends State<Step3Page> {
  String _playlistName = '';
  String _coverUrl = '';

  String _previewUrl = '';

  void _preview() {
    setState(() => _previewUrl = _coverUrl);
  }

  void _continue() {
    if (_playlistName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ponle un nombre a tu playlist')),
      );
      return;
    }

    widget.onContinue(
      widget.profile.copyWith(
        playlistName: _playlistName,
        coverUrl: _coverUrl,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const StepHeader(
            step: 3,
            title: 'Tu primera playlist',
            subtitle: 'Dale un nombre y una portada',
          ),
          const SizedBox(height: 32),
          LabeledTextField(
            label: 'Nombre de la playlist',
            hint: 'Chill Vibes Songs',
            onChanged: (value) => _playlistName = value,
          ),
          LabeledTextField(
            label: 'URL de la portada',
            hint: 'https://picsum.photos/300',
            icon: Icons.link,
            onChanged: (value) => _coverUrl = value,
          ),
          SecondaryButton(text: 'Previsualizar', onPressed: _preview),
          const SizedBox(height: 24),
          Center(child: PlaylistCover(url: _previewUrl, size: 180)),
          const SizedBox(height: 32),
          PrimaryButton(text: 'Continuar', onPressed: _continue),
        ],
      ),
    );
  }
}
