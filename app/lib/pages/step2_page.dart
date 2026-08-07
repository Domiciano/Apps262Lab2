import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// Onboarding step 2: favorite artist and mood. TODO part 2.
class Step2Page extends StatefulWidget {
  const Step2Page({
    super.key,
    required this.profile,
    required this.onContinue,
  });

  final MusicProfile profile;
  final Function(MusicProfile) onContinue;

  @override
  State<Step2Page> createState() => _Step2PageState();
}

class _Step2PageState extends State<Step2Page> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO part 2'));
  }
}
