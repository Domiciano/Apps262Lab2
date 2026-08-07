import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../widgets/labeled_text_field.dart';
import '../widgets/playlist_cover.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/step_header.dart';

/// Onboarding step 3: name and cover of the first playlist.
///
/// It is a [StatefulWidget] because of the preview button: for the cover to
/// change, the URL has to be stored in the State and `setState` called.
class Step3Screen extends StatefulWidget {
  const Step3Screen({super.key});

  @override
  State<Step3Screen> createState() => _Step3ScreenState();
}

class _Step3ScreenState extends State<Step3Screen> {
  String _playlistName = '';
  String _coverUrl = '';

  /// The URL currently shown in the preview. It is different from [_coverUrl]:
  /// it only updates when the user presses the preview button.
  String _previewUrl = '';

  void _preview() {
    setState(() => _previewUrl = _coverUrl);
  }

  void _goToSummary(MusicProfile profile) {
    if (_playlistName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ponle un nombre a tu playlist')),
      );
      return;
    }

    final updated = profile.copyWith(
      playlistName: _playlistName,
      coverUrl: _coverUrl,
    );

    Navigator.pushNamed(context, '/summary', arguments: updated);
  }

  @override
  Widget build(BuildContext context) {
    final profile = ModalRoute.of(context)!.settings.arguments as MusicProfile;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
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
              PrimaryButton(
                text: 'Continuar',
                onPressed: () => _goToSummary(profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
