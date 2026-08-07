import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Square showing a playlist cover.
///
/// If [url] is empty or the image fails to load, it shows a music note icon
/// instead of blowing up.
class PlaylistCover extends StatelessWidget {
  const PlaylistCover({super.key, this.url, this.size = 64});

  final String? url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final source = url ?? '';

    return Container(
      width: size,
      height: size,
      // The rounded corners live in the decoration, and `clipBehavior` makes
      // the image respect them. Image.network has no borderRadius of its own.
      // The background color doubles as the placeholder backdrop.
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: source.isEmpty
          ? _placeholder()
          : Image.network(
              source,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _placeholder(),
            ),
    );
  }

  Widget _placeholder() {
    return Icon(
      Icons.music_note,
      color: AppColors.textSecondary,
      size: size * 0.4,
    );
  }
}
