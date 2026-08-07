import 'package:flutter/material.dart';

/// PART 5 — Your turn. This is the Screen that hosts the three Pages.
///
/// Mockups: `mockups/06-home-inicio.png`, `07-home-playlist.png`,
/// `08-home-perfil.png`
///
/// What it has to do:
///
/// 1. Be a [StatefulWidget] with `int _currentIndex = 0`.
/// 2. Receive the [MusicProfile] with
///    `ModalRoute.of(context)!.settings.arguments as MusicProfile`.
/// 3. In the `body`, show the Page matching the index:
///    0 → [HomePage], 1 → [PlaylistPage], 2 → [ProfilePage].
///    You pass the profile to all three through their constructor.
/// 4. An [AppTopBar] in the `appBar` of the Scaffold, with the title of the
///    active tab: 'Inicio', 'Tu playlist' or 'Perfil'. The title belongs to
///    the Screen, not to the Pages — that is why the bar stays put while the
///    body changes.
/// 5. A [BottomNavigationBar] with EXACTLY 3 items:
///    "Inicio" (`Icons.home`), "Playlist" (`Icons.music_note`) and
///    "Perfil" (`Icons.person`), with `currentIndex: _currentIndex` and an
///    `onTap` that calls `setState`.
///    Use `type: BottomNavigationBarType.fixed`, otherwise Flutter hides the
///    labels of the inactive items.
///
/// ─────────────────────────────────────────────────────────────────────
/// PART 7 — When you get to the profile editor, this Screen also has to keep
/// the changes coming back from it. The trick is a field that starts as null
/// and wins over the original argument once it is filled:
///
///     MusicProfile? _editedProfile;
///
///     @override
///     Widget build(BuildContext context) {
///       final original =
///           ModalRoute.of(context)!.settings.arguments as MusicProfile;
///       final profile = _editedProfile ?? original;
///       ...
///     }
///
/// And the method that opens the editor and waits for the answer:
///
///     Future<void> _editProfile(MusicProfile profile) async {
///       final result = await Navigator.pushNamed(
///         context, '/edit-profile', arguments: profile,
///       );
///       if (!mounted) return;
///       if (result != null) {
///         setState(() => _editedProfile = result as MusicProfile);
///       }
///     }
///
/// Two things to watch out for in that method:
///
/// - You CANNOT write `pushNamed<MusicProfile>(...)`. Routes coming from the
///   `routes` table of MaterialApp produce a `MaterialPageRoute<dynamic>`, and
///   that type cannot be cast. Ask without a type and cast the result instead,
///   just like with `arguments`.
/// - If the user goes back with the arrow instead of saving, `null` arrives.
///   That is why you check before touching the state.
///
/// You pass that method to [ProfilePage] through its `onEdit` parameter.
///
/// [ProfilePage] also needs an `onSignOut`. That one goes back to the login
/// wiping the whole history, so the user cannot come back into the app with
/// the back arrow. It is the same `pushNamedAndRemoveUntil` the summary used
/// to get in, only in the opposite direction:
///
///     void _signOut() {
///       Navigator.pushNamedAndRemoveUntil(
///         context, '/', (Route<dynamic> route) => false,
///       );
///     }
/// ─────────────────────────────────────────────────────────────────────
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('TODO Part 5 — Main screen')),
    );
  }
}
