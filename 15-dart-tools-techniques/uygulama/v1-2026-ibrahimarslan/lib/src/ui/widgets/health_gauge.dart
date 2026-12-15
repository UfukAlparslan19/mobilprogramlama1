import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Dairesel sağlık puanı göstergesi (0–100). Renk puana göre değişir.
class HealthGauge extends StatelessWidget {
  const HealthGauge({super.key, required this.score, this.size = 148});

  final int score;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = scoreColor(score);
    return Semantics(
      label: 'Sağlık puanı $score / 100',
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: HealthGaugePainter(score: score, color: color),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$score',
                  key: const ValueKey('health-score'),
                  style: TextStyle(
                    fontSize: size * 0.3,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    color: color,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'sağlık / 100',
                  style: TextStyle(
                    fontSize: size * 0.095,
                    fontWeight: FontWeight.w500,
                    color: ClinicColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HealthGaugePainter extends CustomPainter {
  HealthGaugePainter({required this.score, required this.color});

  final int score;
  final Color color;

  static const _startAngle = math.pi * 0.75; // sol alt
  static const _sweep = math.pi * 1.5; // 270°

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.085;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2 + 2);

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = ClinicColors.surfaceHighest;
    canvas.drawArc(arcRect, _startAngle, _sweep, false, track);

    // Ölçek çentikleri (her 10 puanda bir).
    final tick = Paint()
      ..color = ClinicColors.outlineStrong
      ..strokeWidth = 1.5;
    final center = rect.center;
    final outer = arcRect.width / 2 - stroke / 2 - 5;
    for (var i = 0; i <= 10; i++) {
      final a = _startAngle + _sweep * i / 10;
      final dir = Offset(math.cos(a), math.sin(a));
      canvas.drawLine(center + dir * outer, center + dir * (outer - 5), tick);
    }

    final value = score.clamp(0, 100) / 100;
    if (value <= 0) return;
    final progress = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 2,
        colors: [color.withValues(alpha: 0.75), color, color],
        stops: const [0, 0.5, 1],
        transform: const GradientRotation(_startAngle),
      ).createShader(arcRect);
    canvas.drawArc(arcRect, _startAngle, _sweep * value, false, progress);

    // Uçta parlayan nokta.
    final endAngle = _startAngle + _sweep * value;
    final r = arcRect.width / 2;
    final tip = center + Offset(math.cos(endAngle), math.sin(endAngle)) * r;
    canvas.drawCircle(
      tip,
      stroke * 0.32,
      Paint()..color = Colors.white.withValues(alpha: 0.9),
    );
  }

  @override
  bool shouldRepaint(HealthGaugePainter oldDelegate) =>
      oldDelegate.score != score || oldDelegate.color != color;
}
