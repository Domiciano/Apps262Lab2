import 'package:flutter/material.dart';
import 'package:icesi_beats/components/labeled_text_field.dart';
import 'package:icesi_beats/components/mood_button.dart';
import 'package:icesi_beats/components/primary_button.dart';
import 'package:icesi_beats/components/step_header.dart';

/// Onboarding step 2: favorite artist and mood. TODO part 2.
class Step2Page extends StatefulWidget {
  final Function() onContinue;
  final Function() onPrevious;

  const Step2Page({
    super.key,
    required this.onContinue,
    required this.onPrevious,
  });

  @override
  State<Step2Page> createState() => _Step2PageState();
}

class _Step2PageState extends State<Step2Page> {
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
            step: 2,
            title: '¿Qué te mueve?',
            subtitle: "Con esto armamos tus recomendaciones",
          ),
          SizedBox(height: 24),
          LabeledTextField(
            label: "Artista favorito",
            hint: "Eminem",
            onChanged: (a) {},
          ),
          Text("Tu mood"),
          SizedBox(height: 16),
          Row(
            children: [
              MoodButton(text: "Chill", isSelected: true, onPressed: () {}),
              MoodButton(text: "Fiesta", isSelected: false, onPressed: () {}),
              MoodButton(text: "Enfoque", isSelected: false, onPressed: () {}),
            ],
          ),

          Spacer(),
          PrimaryButton(
            text: "Continuar",
            onPressed: () {
              widget.onContinue();
            },
          ),
        ],
      ),
    );
  }
}
