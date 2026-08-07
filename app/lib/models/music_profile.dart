/// Profile filled in step by step during the onboarding.
class MusicProfile {
  final String email;
  final String name;
  final String username;
  final String favoriteArtist;
  final String mood;
  final String playlistName;
  final String coverUrl;

  const MusicProfile({
    required this.email,
    this.name = '',
    this.username = '',
    this.favoriteArtist = '',
    this.mood = '',
    this.playlistName = '',
    this.coverUrl = '',
  });

  MusicProfile copyWith({
    String? email,
    String? name,
    String? username,
    String? favoriteArtist,
    String? mood,
    String? playlistName,
    String? coverUrl,
  }) {
    return MusicProfile(
      email: email ?? this.email,
      name: name ?? this.name,
      username: username ?? this.username,
      favoriteArtist: favoriteArtist ?? this.favoriteArtist,
      mood: mood ?? this.mood,
      playlistName: playlistName ?? this.playlistName,
      coverUrl: coverUrl ?? this.coverUrl,
    );
  }
}
