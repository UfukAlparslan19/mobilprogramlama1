import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../theme/app_theme.dart';

/// Finans360 standart yuvarlatılmış, dengeli gölgeli ve dokunma mikro animasyonlu kartı.
class FinanceCard extends StatefulWidget {
  const FinanceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.margin,
    this.borderRadius = AppConstants.cardRadius,
    this.gradient,
    this.color,
    this.borderColor,
    this.glowColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Gradient? gradient;
  final Color? color;
  final Color? borderColor;
  final Color? glowColor;
  final VoidCallback? onTap;

  @override
  State<FinanceCard> createState() => _FinanceCardState();
}

class _FinanceCardState extends State<FinanceCard> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (widget.onTap == null || _isPressed == value) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final radius = BorderRadius.circular(widget.borderRadius);
    final hasGradient = widget.gradient != null;
    final effectiveGlow = widget.glowColor ??
        (hasGradient ? AppColors.primary : Colors.black);

    final decoration = BoxDecoration(
      color: hasGradient ? null : (widget.color ?? context.cardSurface),
      gradient: widget.gradient ??
          (widget.color == null && isDark
              ? LinearGradient(
                  colors: [
                    AppColors.cardElevatedDark.withValues(alpha: 0.55),
                    AppColors.cardDark,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null),
      borderRadius: radius,
      border: Border.all(
        color: widget.borderColor ??
            (hasGradient
                ? Colors.white.withValues(alpha: 0.20)
                : (isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : AppColors.borderLight)),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: effectiveGlow.withValues(
            alpha: hasGradient
                ? (isDark ? 0.30 : 0.22)
                : (widget.glowColor != null
                    ? (isDark ? 0.16 : 0.10)
                    : (isDark ? 0.26 : 0.06)),
          ),
          blurRadius: hasGradient ? 26 : 18,
          spreadRadius: hasGradient ? -2 : -4,
          offset: Offset(0, hasGradient ? 12 : 8),
        ),
        if (!hasGradient && isDark)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
      ],
    );

    final card = AnimatedScale(
      scale: _isPressed ? 0.985 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOutCubic,
      child: Container(
        margin: widget.margin,
        decoration: decoration,
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: widget.onTap,
            onHighlightChanged: _setPressed,
            borderRadius: radius,
            splashColor: (widget.glowColor ?? AppColors.primary)
                .withValues(alpha: 0.12),
            highlightColor: Colors.white.withValues(alpha: 0.03),
            child: Padding(
              padding: widget.padding,
              child: widget.child,
            ),
          ),
        ),
      ),
    );

    return card;
  }
}
