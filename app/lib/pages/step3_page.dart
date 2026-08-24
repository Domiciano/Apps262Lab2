import 'package:flutter/material.dart';
import 'package:icesi_beats/components/labeled_text_field.dart';
import 'package:icesi_beats/components/playlist_cover.dart';
import 'package:icesi_beats/components/primary_button.dart';
import 'package:icesi_beats/components/secondary_button.dart';
import 'package:icesi_beats/components/step_header.dart';

/// Onboarding step 3: playlist name and cover. TODO part 3.
class Step3Page extends StatefulWidget {
  final Function() onContinue;
  final Function() onPrevious;

  const Step3Page({
    super.key,
    required this.onContinue,
    required this.onPrevious,
  });

  @override
  State<Step3Page> createState() => _Step3PageState();
}

class _Step3PageState extends State<Step3Page> {
  String url =
      "https://ksassets.timeincuk.net/wp/uploads/sites/55/2013/09/RadioheadTheBends600-2.jpg";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {
              widget.onPrevious();
            },
            icon: Icon(Icons.arrow_back),
          ),
          StepHeader(
            step: 3,
            title: 'Tu primera playlist',
            subtitle: "Dale un nombre y una portada",
          ),
          SizedBox(height: 24),
          LabeledTextField(
            label: "Nombre del playlist",
            hint: "Playlist espectacular",
            onChanged: (a) {},
          ),
          LabeledTextField(
            label: "Url de la portada",
            hint: "https://",
            onChanged: (a) {},
            icon: Icons.music_note,
          ),
          SecondaryButton(text: "Previsualizar", onPressed: () {}),
          PlaylistCover(url: url),
          Spacer(),
          PrimaryButton(text: "Continuar", onPressed: () {}),
        ],
      ),
    );
  }
}
