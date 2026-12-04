import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'glow_surface.dart';

class GlowCard extends StatelessWidget {
  const GlowCard({
    super.key,
    required this.child,
    this.tint,
    this.intensity = GlowIntensity.card,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final Color? tint;
  final GlowIntensity intensity;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return GlowSurface(
      intensity: intensity,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: AppColors.surface,
          gradient: tint == null
              ? null
              : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.alphaBlend(
                        tint!.withValues(alpha: 0.14), AppColors.surface),
                    AppColors.surface,
                  ],
                ),
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.value,
    required this.label,
    this.tint,
  });

  final String value;
  final String label;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return GlowCard(
      tint: tint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: text.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label,
              style: text.bodyMedium?.copyWith(color: AppColors.textMuted)),
        ],
      ),
    );
  }
}
