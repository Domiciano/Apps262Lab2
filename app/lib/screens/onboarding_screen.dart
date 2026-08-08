import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../pages/step1_page.dart';
import '../pages/step2_page.dart';
import '../pages/step3_page.dart';
import '../pages/summary_page.dart';

/// Screen that hosts the four onboarding pages.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentStep = 0;

  MusicProfile? _profile;

  void _goToNextStep(MusicProfile updated) {
    setState(() {
      _profile = updated;
      _currentStep++;
    });
  }

  void _goBack() {
    if (_currentStep == 0) {
      Navigator.pop(context);
    } else {
      setState(() => _currentStep--);
    }
  }

  void _start(MusicProfile profile) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/main',
      (route) => false,
      arguments: profile,
    );
  }

  Widget _currentPage(String email) {
    final profile = _profile;
    if (profile == null) {
      return Step1Page(email: email, onContinue: _goToNextStep);
    }
    if (_currentStep == 0) {
      return Step1Page(email: email, onContinue: _goToNextStep);
    }
    if (_currentStep == 1) {
      return Step2Page(profile: profile, onContinue: _goToNextStep);
    }
    if (_currentStep == 2) {
      return Step3Page(profile: profile, onContinue: _goToNextStep);
    }
    return SummaryPage(profile: profile, onStart: () => _start(profile));
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBack,
        ),
      ),
      resizeToAvoidBottomInset: false,
      body: SafeArea(child: _currentPage(email)),
    );
  }
}
