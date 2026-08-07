import 'package:flutter/material.dart';

import '../components/app_top_bar.dart';
import '../models/music_profile.dart';
import '../pages/home_page.dart';
import '../pages/playlist_page.dart';
import '../pages/profile_page.dart';
import '../theme/app_theme.dart';

/// Main screen. Hosts the three tab pages.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  MusicProfile? _editedProfile;

  Future<void> _editProfile(MusicProfile profile) async {
    final result = await Navigator.pushNamed(
      context,
      '/edit-profile',
      arguments: profile,
    );

    if (!mounted) return;

    if (result != null) {
      setState(() => _editedProfile = result as MusicProfile);
    }
  }

  void _signOut() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
      (route) => false,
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

    const titles = ['Inicio', 'Tu playlist', 'Perfil'];

    return Scaffold(
      appBar: AppTopBar(title: titles[_currentIndex]),
      body: SafeArea(child: pages[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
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
