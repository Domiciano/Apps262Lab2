import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// Onboarding step 1: name and username. TODO part 2.
class Step1Page extends StatefulWidget {
  const Step1Page({
    super.key,
    required this.profile,
    required this.onContinue,
  });

  final MusicProfile profile;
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
