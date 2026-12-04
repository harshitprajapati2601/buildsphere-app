import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class NumberedAccordion extends StatelessWidget {
  const NumberedAccordion({
    super.key,
    required this.number,
    required this.title,
    required this.child,
  });

  final int number;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: AppColors.border),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        shape: shape,
        collapsedShape: shape,
        backgroundColor: AppColors.surfaceRaised,
        collapsedBackgroundColor: AppColors.surface,
        leading: CircleAvatar(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.onAccent,
          child: Text(number.toString().padLeft(2, '0')),
        ),
        title: Text(title),
        childrenPadding: const EdgeInsets.all(16),
        children: [child],
      ),
    );
  }
}
