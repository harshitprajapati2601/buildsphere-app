import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'glow_surface.dart';

class GlowTableRow extends StatelessWidget {
  const GlowTableRow({super.key, required this.cells, this.onTap});

  final List<Widget> cells;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GlowSurface(
      radius: 0,
      intensity: GlowIntensity.subtle,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              for (final cell in cells)
                Expanded(
                  child: Align(alignment: Alignment.centerLeft, child: cell),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
