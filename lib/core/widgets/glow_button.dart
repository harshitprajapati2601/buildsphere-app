import 'package:flutter/material.dart';

import 'glow_surface.dart';

class GlowButton extends StatelessWidget {
  const GlowButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.secondary = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool secondary;

  @override
  Widget build(BuildContext context) {
    final button = secondary
        ? OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(64, 48),
              shape: const StadiumBorder(),
            ),
            onPressed: onPressed,
            child: Text(label),
          )
        : FilledButton(onPressed: onPressed, child: Text(label));
    if (onPressed == null) return button;
    return GlowSurface(radius: 24, child: button);
  }
}
