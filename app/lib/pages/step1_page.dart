import 'package:flutter/material.dart';
import 'package:icesi_beats/components/labeled_text_field.dart';
import 'package:icesi_beats/components/primary_button.dart';
import 'package:icesi_beats/components/secondary_button.dart';
import 'package:icesi_beats/components/step_header.dart';
import 'package:icesi_beats/models/music_profile.dart';

/// Onboarding step 1: name and username. TODO part 2.
class Step1Page extends StatefulWidget {
  final Function() onContinue;
  final Function() onPrevious;
  final MusicProfile profile;

  const Step1Page({
    super.key,
    required this.profile,
    required this.onContinue,
    required this.onPrevious,
  });

  @override
  State<Step1Page> createState() => _Step1PageState();
}

class _Step1PageState extends State<Step1Page> {
  TextEditingController nameControl = TextEditingController();
  TextEditingController usernameControl = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameControl.text = widget.profile.name;
    usernameControl.text = widget.profile.username;
  }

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
            step: 1,
            title: '¿Cómo te llamas?',
            subtitle: "Así sabremo cómo saludarte",
          ),
          SizedBox(height: 24),
          TextField(controller: nameControl),
          TextField(controller: usernameControl),
          Spacer(),
          PrimaryButton(
            text: "Continuar",
            onPressed: () {
              String name = nameControl.text;
              print(name);
              String username = usernameControl.text;
              print(username);

              widget.profile.name = name;
              widget.profile.username = username;

              widget.onContinue();
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameControl.dispose();
    usernameControl.dispose();
  }
}
