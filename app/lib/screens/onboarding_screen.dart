import 'package:flutter/material.dart';
import 'package:icesi_beats/components/app_top_bar.dart';
import 'package:icesi_beats/models/music_profile.dart';
import 'package:icesi_beats/pages/step1_page.dart';
import 'package:icesi_beats/pages/step2_page.dart';
import 'package:icesi_beats/pages/step3_page.dart';
import 'package:icesi_beats/pages/summary_page.dart';

/// Screen that hosts the four onboarding pages. TODO part 2.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late MusicProfile profile;
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    profile = MusicProfile();
  }

  void nextPage() {
    setState(() {
      currentPage = currentPage + 1;
    });
  }

  void previousPage() {
    if (currentPage == 0) {
      Navigator.pop(context);
    } else {
      setState(() {
        currentPage = currentPage - 1;
      });
    }
  }

  Widget getCurrentScreen() {
    switch (currentPage) {
      case 0:
        return Step1Page(
          profile: profile,
          onPrevious: previousPage,
          onContinue: nextPage,
        );
      case 1:
        return Step2Page(onPrevious: previousPage, onContinue: nextPage);
      case 2:
        return Step3Page(onPrevious: previousPage, onContinue: nextPage);
      case 3:
        return SummaryPage();
      default:
        return SummaryPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: getCurrentScreen()));
  }
}
