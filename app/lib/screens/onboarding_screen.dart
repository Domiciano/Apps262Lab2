import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../pages/step1_page.dart';
import '../pages/step2_page.dart';
import '../pages/step3_page.dart';
import '../pages/summary_page.dart';

/// EXAMPLE SCREEN — already solved. It is the template for [MainScreen].
///
/// This is a Screen that hosts four Pages. Notice the shape of it, because
/// [MainScreen] does exactly the same with its three tabs:
///
/// - The Screen owns the [Scaffold] and the AppBar. The Pages have neither.
/// - The Screen owns the STATE: which page is showing (`_currentStep`) and the
///   profile being filled in (`_profile`).
/// - Moving between pages is NOT navigation. There is no `Navigator` here,
///   only `setState` changing an index. That is why the AppBar stays still.
/// - Each Page receives what it needs through its constructor, and reports
///   back through a callback (`onContinue`). The Page never touches the
///   Screen's state directly.
///
/// The pattern of lifting the data up to the host is what lets the profile
/// survive while the user moves from one step to the next: each Page's State
/// is destroyed when it stops showing, but [_profile] lives here.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  /// Which page is showing: 0, 1, 2 for the steps and 3 for the summary.
  int _currentStep = 0;

  /// Starts as null and wins over the initial profile once a step fills it in.
  MusicProfile? _profile;

  /// Called by every step with the profile it just completed.
  void _goToNextStep(MusicProfile updated) {
    setState(() {
      _profile = updated;
      _currentStep++;
    });
  }

  /// The AppBar arrow goes back one page. On the first one there is no page
  /// left, so it leaves the Screen and returns to the login.
  void _goBack() {
    if (_currentStep == 0) {
      Navigator.pop(context);
    } else {
      setState(() => _currentStep--);
    }
  }

  /// Here the Navigator does come in: the onboarding is over and we enter the
  /// app wiping the whole history, so there is no way back into it.
  void _start(MusicProfile profile) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/main',
      // Always returning false removes every previous route.
      (Route<dynamic> route) => false,
      arguments: profile,
    );
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)!.settings.arguments as String;
    final profile = _profile ?? MusicProfile(email: email);

    final pages = [
      Step1Page(profile: profile, onContinue: _goToNextStep),
      Step2Page(profile: profile, onContinue: _goToNextStep),
      Step3Page(profile: profile, onContinue: _goToNextStep),
      SummaryPage(profile: profile, onStart: () => _start(profile)),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBack,
        ),
      ),
      // Steps 1 and 2 end in a Spacer. Without this, the keyboard would
      // overflow their Column.
      resizeToAvoidBottomInset: false,
      body: SafeArea(child: pages[_currentStep]),
    );
  }
}
