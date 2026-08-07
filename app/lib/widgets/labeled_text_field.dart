import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// A text field with its label on top.
///
/// It is a [StatefulWidget] because it has to OWN its
/// [TextEditingController]:
///
/// - The controller lives in the [State], not inside `build()`. The State
///   survives widget rebuilds, so the typed text is not lost when the tree is
///   repainted (for example, when the screen holding it calls `setState`).
/// - Since the component created it, the component releases it in [dispose].
///   Otherwise every field that disappears would leak memory.
///
///     LabeledTextField(
///       label: 'Artista favorito',
///       hint: 'Bad Bunny',
///       onChanged: (value) => _artist = value,
///     )
class LabeledTextField extends StatefulWidget {
  const LabeledTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.onChanged,
    this.isPassword = false,
    this.icon,
  });

  /// Text shown above the field.
  final String label;

  /// Grey text shown while the field is empty.
  final String hint;

  /// Called with the full value every time the user types.
  final Function(String) onChanged;

  /// When true the text is masked with dots (for passwords).
  final bool isPassword;

  /// Optional icon on the left, inside the field.
  final IconData? icon;

  @override
  State<LabeledTextField> createState() => _LabeledTextFieldState();
}

class _LabeledTextFieldState extends State<LabeledTextField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            onChanged: (value) => widget.onChanged(value),
            obscureText: widget.isPassword,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
              prefixIcon: widget.icon == null
                  ? null
                  : Icon(
                      widget.icon,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
              filled: true,
              fillColor: AppColors.field,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 18,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
