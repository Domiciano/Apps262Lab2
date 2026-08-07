import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// Onboarding step 3: playlist name and cover. TODO part 3.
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
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO part 3'));
  }
}
