import 'package:flutter/material.dart';

import '../models/music_profile.dart';

/// Summary of everything collected in the onboarding. TODO part 4.
class SummaryPage extends StatelessWidget {
  const SummaryPage({
    super.key,
    required this.profile,
    required this.onStart,
  });

  final MusicProfile profile;
  final Function() onStart;

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('TODO part 4'));
  }
}
