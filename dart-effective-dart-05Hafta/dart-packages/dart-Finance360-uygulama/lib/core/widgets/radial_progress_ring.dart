import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Bütçe ve kategori kartlarında kullanılan animasyonlu dairesel ilerleme halkası.
class RadialProgressRing extends StatelessWidget {
  const RadialProgressRing({
    super.key,
    required this.progress,
    required this.size,
    required this.strokeWidth,
    required this.activeColor,
    this.secondaryColor,
    this.trackColor,
    this.showTicks = false,
    this.centerChild,
  });

  final double progress;
  final double size;
  final double strokeWidth;
  final Color activeColor;
  final Color? secondaryColor;
  final Color? trackColor;
  final bool showTicks;
  final Widget? centerChild;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped),
      duration: const Duration(milliseconds: 780),
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, child) {
        return SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _RadialRingPainter(
              progress: animatedValue,
              strokeWidth: strokeWidth,
              activeColor: activeColor,
              secondaryColor: secondaryColor ?? activeColor,
              trackColor: trackColor ?? Colors.white.withValues(alpha: 0.14),
              showTicks: showTicks,
            ),
            child: Center(child: child),
          ),
        );
      },
      child: centerChild,
    );
  }
}

class _RadialRingPainter extends CustomPainter {
  _RadialRingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.activeColor,
    required this.secondaryColor,
    required this.trackColor,
    required this.showTicks,
  });

  final double progress;
  final double strokeWidth;
  final Color activeColor;
  final Color secondaryColor;
  final Color trackColor;
  final bool showTicks;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final tickOffset = showTicks ? 10.0 : 0.0;
    final radius = (math.min(size.width, size.height) / 2) -
        (strokeWidth / 2) -
        tickOffset;

    if (showTicks) {
      final tickPaint = Paint()
        ..color = trackColor.withValues(alpha: 0.6)
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round;
      const tickCount = 48;
      final outerTickR = radius + (strokeWidth / 2) + 8;
      final innerTickR = radius + (strokeWidth / 2) + 4;
      for (var i = 0; i < tickCount; i++) {
        final angle = (i / tickCount) * math.pi * 2;
        final p1 = Offset(
          center.dx + math.cos(angle) * innerTickR,
          center.dy + math.sin(angle) * innerTickR,
        );
        final p2 = Offset(
          center.dx + math.cos(angle) * outerTickR,
          center.dy + math.sin(angle) * outerTickR,
        );
        canvas.drawLine(p1, p2, tickPaint);
      }
    }

    // Arka plan iz halkası
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = trackColor;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0.001) return;

    final sweepAngle = progress * math.pi * 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Hafif dış parlama
    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth + 3
      ..strokeCap = StrokeCap.round
      ..color = activeColor.withValues(alpha: 0.25)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
    canvas.drawArc(rect, -math.pi / 2, sweepAngle, false, glowPaint);

    // Ana ilerleme yayı
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: math.pi * 1.5,
        colors: [activeColor, secondaryColor, activeColor],
      ).createShader(rect);

    canvas.drawArc(rect, -math.pi / 2, sweepAngle, false, arcPaint);
  }

  @override
  bool shouldRepaint(covariant _RadialRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.secondaryColor != secondaryColor ||
        oldDelegate.trackColor != trackColor;
  }
}
