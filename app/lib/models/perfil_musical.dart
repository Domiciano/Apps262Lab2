/// El objeto que se va llenando paso a paso durante el onboarding.
///
/// Cada pantalla lo recibe como argumento, le agrega lo suyo con [copyWith]
/// y lo empuja a la siguiente. Este archivo ya está listo.
class PerfilMusical {
  final String correo;
  final String nombre;
  final String username;
  final String artistaFavorito;
  final String mood;
  final String nombrePlaylist;
  final String portadaUrl;

  const PerfilMusical({
    required this.correo,
    this.nombre = '',
    this.username = '',
    this.artistaFavorito = '',
    this.mood = '',
    this.nombrePlaylist = '',
    this.portadaUrl = '',
  });

  /// Devuelve una copia del perfil cambiando solo los campos que le pases.
  ///
  ///     final actualizado = perfil.copyWith(mood: 'Chill');
  PerfilMusical copyWith({
    String? correo,
    String? nombre,
    String? username,
    String? artistaFavorito,
    String? mood,
    String? nombrePlaylist,
    String? portadaUrl,
  }) {
    return PerfilMusical(
      correo: correo ?? this.correo,
      nombre: nombre ?? this.nombre,
      username: username ?? this.username,
      artistaFavorito: artistaFavorito ?? this.artistaFavorito,
      mood: mood ?? this.mood,
      nombrePlaylist: nombrePlaylist ?? this.nombrePlaylist,
      portadaUrl: portadaUrl ?? this.portadaUrl,
    );
  }
}
