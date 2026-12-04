import 'package:flutter/material.dart';

/// One large, slow RGB glow. Use on login, dashboards and empty states only.
class AmbientBackground extends StatefulWidget {
  const AmbientBackground({super.key, required this.child});

  final Widget child;

  @override
  State<AmbientBackground> createState() => _AmbientBackgroundState();
}

class _AmbientBackgroundState extends State<AmbientBackground> {
  Alignment _target = Alignment.topCenter;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return LayoutBuilder(
      builder: (context, box) => MouseRegion(
        onHover: still
            ? null
            : (e) => setState(() {
                  _target = Alignment(
                    e.localPosition.dx / box.maxWidth * 2 - 1,
                    e.localPosition.dy / box.maxHeight * 2 - 1,
                  );
                }),
        child: Stack(
          fit: StackFit.expand,
          children: [
            IgnorePointer(
              child: AnimatedAlign(
                alignment: _target,
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOut,
                child: const SizedBox.square(
                  dimension: 520,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Color(0x33E5484D),
                          Color(0x2630A46C),
                          Color(0x1F8E4EC6),
                          Color(0x008E4EC6),
                        ],
                        stops: [0, 0.35, 0.65, 1],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            widget.child,
          ],
        ),
      ),
    );
  }
}
