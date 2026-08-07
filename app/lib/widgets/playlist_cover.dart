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

    // Image.network has no borderRadius, so the rounding is done by clipping.
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: size,
        height: size,
        child: source.isEmpty
            ? _placeholder()
            : Image.network(
                source,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _placeholder(),
              ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.field,
      alignment: Alignment.center,
      child: Icon(
        Icons.music_note,
        color: AppColors.textSecondary,
        size: size * 0.4,
      ),
    );
  }
}
