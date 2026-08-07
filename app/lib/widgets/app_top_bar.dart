import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Top bar of the main screen: the brand mark plus the title of the tab
/// currently showing.
///
/// It implements [PreferredSizeWidget] because that is what a [Scaffold]
/// requires from anything handed to its `appBar`. The Scaffold needs to know
/// how tall the bar is BEFORE laying out the body, and a plain widget cannot
/// answer that. That is the whole job of [preferredSize].
///
///     Scaffold(
///       appBar: AppTopBar(title: 'Inicio'),
///       body: ...,
///     )
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: AppColors.green,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.music_note,
              color: Colors.black,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
