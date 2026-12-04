import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

enum GlowIntensity {
  hero(0.22),
  card(0.14),
  subtle(0.06);

  const GlowIntensity(this.opacity);
  final double opacity;
}

/// Paints a soft RGB glow that follows the mouse, or pulses on touch.
class GlowSurface extends StatefulWidget {
  const GlowSurface({
    super.key,
    required this.child,
    this.radius = 16,
    this.intensity = GlowIntensity.card,
  });

  final Widget child;
  final double radius;
  final GlowIntensity intensity;

  @override
  State<GlowSurface> createState() => _GlowSurfaceState();
}

class _GlowSurfaceState extends State<GlowSurface>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 150),
    reverseDuration: const Duration(milliseconds: 250),
  );
  final ValueNotifier<Offset> _pointer = ValueNotifier(Offset.zero);

  @override
  void dispose() {
    _fade.dispose();
    _pointer.dispose();
    super.dispose();
  }

  void _touchDown(PointerDownEvent event) {
    if (event.kind != PointerDeviceKind.touch) return;
    _pointer.value = event.localPosition;
    _fade.forward().then((_) {
      if (mounted) _fade.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return MouseRegion(
      onEnter: (e) {
        _pointer.value = e.localPosition;
        _fade.forward();
      },
      onHover: (e) => _pointer.value = e.localPosition,
      onExit: (_) => _fade.reverse(),
      child: Listener(
        onPointerDown: _touchDown,
        child: CustomPaint(
          foregroundPainter:
              _GlowPainter(_fade, _pointer, widget, reduceMotion),
          child: widget.child,
        ),
      ),
    );
  }
}

class _GlowPainter extends CustomPainter {
  _GlowPainter(this.fade, this.pointer, this.config, this.reduceMotion)
      : super(repaint: Listenable.merge([fade, pointer]));

  final Animation<double> fade;
  final ValueNotifier<Offset> pointer;
  final GlowSurface config;
  final bool reduceMotion;

  @override
  void paint(Canvas canvas, Size size) {
    if (fade.value == 0) return;
    final shape = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(config.radius),
    );

    // Reduce motion: a static soft border only.
    if (reduceMotion) {
      canvas.drawRRect(
        shape.deflate(0.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..color = const Color(0x808E4EC6),
      );
      return;
    }

    Shader glow(double opacity) => ui.Gradient.radial(
          pointer.value,
          180,
          [
            const Color(0xFFE5484D).withValues(alpha: opacity),
            const Color(0xFF30A46C).withValues(alpha: opacity * 0.7),
            const Color(0xFF8E4EC6).withValues(alpha: opacity * 0.5),
            const Color(0x008E4EC6),
          ],
          [0, 0.35, 0.65, 1],
        );

    canvas.drawRRect(
      shape,
      Paint()..shader = glow(config.intensity.opacity * fade.value),
    );
    canvas.drawRRect(
      shape.deflate(0.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..shader = glow(0.9 * fade.value),
    );
  }

  @override
  bool shouldRepaint(_GlowPainter old) =>
      old.config != config || old.reduceMotion != reduceMotion;
}
