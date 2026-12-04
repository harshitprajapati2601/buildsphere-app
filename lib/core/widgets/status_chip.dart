import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

enum AppStatus {
  available('Available', AppColors.success),
  reserved('Reserved', AppColors.warning),
  sold('Sold', AppColors.danger),
  paid('Paid', AppColors.success),
  partiallyPaid('Partially paid', AppColors.warning),
  pending('Pending', Color(0xFF6B7A99)),
  overdue('Overdue', AppColors.danger);

  const AppStatus(this.label, this.color);
  final String label;
  final Color color;
}

/// Always shows a text label, never colour alone.
class StatusChip extends StatefulWidget {
  const StatusChip(this.status, {super.key});

  final AppStatus status;

  @override
  State<StatusChip> createState() => _StatusChipState();
}

class _StatusChipState extends State<StatusChip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    value: 1,
  );

  void _sync() {
    final animate = widget.status == AppStatus.overdue &&
        !MediaQuery.disableAnimationsOf(context);
    if (animate) {
      _pulse.repeat(min: 0.5, max: 1, reverse: true);
    } else {
      _pulse.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(StatusChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status != widget.status) _sync();
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.status.color;
    return FadeTransition(
      opacity: _pulse,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          widget.status.label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
