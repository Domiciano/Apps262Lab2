import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// Onboarding step 1: name and username. TODO part 2.
///
/// It is the step that CREATES the profile, from the email that came with the
/// login, and hands it to the host Screen.
class Step1Page extends StatefulWidget {
  const Step1Page({
    super.key,
    required this.email,
    required this.onContinue,
  });

  final String email;
  final Function(MusicProfile) onContinue;

  @override
  State<Step1Page> createState() => _Step1PageState();
}

class _Step1PageState extends State<Step1Page> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO part 2'));
  }
}
