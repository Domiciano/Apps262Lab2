import 'package:flutter/material.dart';

import '../models/music_profile.dart';
import '../pages/home_page.dart';
import '../pages/playlist_page.dart';
import '../pages/profile_page.dart';
import '../theme/app_theme.dart';
import '../widgets/app_top_bar.dart';

/// The main Screen. It is the only one with a [BottomNavigationBar], and it
/// hosts the three Pages in its `body`.
///
/// Switching tabs is NOT navigation: there is no `Navigator` involved, only
/// `_currentIndex` changing and the `body` being repainted. That is why the
/// Scaffold and the bottom bar stay put.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  /// Starts as null and wins over the original profile once the user edits it.
  /// This way no lifecycle method is needed to copy the argument just once.
  MusicProfile? _editedProfile;

  /// Opens the editor and WAITS for the profile it returns.
  Future<void> _editProfile(MusicProfile profile) async {
    // Careful: you cannot write `pushNamed<MusicProfile>(...)` here. Routes
    // registered in the `routes` table of MaterialApp produce a
    // MaterialPageRoute<dynamic>, and that type cannot be cast to
    // Route<MusicProfile?>. Ask without a type and cast the result instead,
    // just like with `arguments`.
    final result = await Navigator.pushNamed(
      context,
      '/edit-profile',
      arguments: profile,
    );

    if (!mounted) return;

    // If the user went back with the arrow instead of saving, null arrives.
    if (result != null) {
      setState(() => _editedProfile = result as MusicProfile);
    }
  }

  /// Signs out: back to the login wiping the whole history, so the user
  /// cannot come back into the app with the back arrow. Same idea the
  /// onboarding used when it entered.
  void _signOut() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final original = ModalRoute.of(context)!.settings.arguments as MusicProfile;
    final profile = _editedProfile ?? original;

    final pages = [
      HomePage(profile: profile),
      PlaylistPage(profile: profile),
      ProfilePage(
        profile: profile,
        onEdit: () => _editProfile(profile),
        onSignOut: _signOut,
      ),
    ];

    // The title belongs to the Screen, not to the Pages: the top bar is part
    // of the Scaffold and stays put while the body changes.
    const titles = ['Inicio', 'Tu playlist', 'Perfil'];

    return Scaffold(
      appBar: AppTopBar(title: titles[_currentIndex]),
      body: SafeArea(child: pages[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        // Without this, Flutter hides the labels of the inactive items.
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.green,
        unselectedItemColor: AppColors.textSecondary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.music_note),
            label: 'Playlist',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
