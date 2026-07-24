import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sentinelpay_ai/core/constants/app_colors.dart';
import 'package:sentinelpay_ai/core/constants/risk_levels.dart';

class AnimatedRiskGauge extends StatefulWidget {
  final int riskScore;
  final RiskLevel riskLevel;

  const AnimatedRiskGauge({
    super.key,
    required this.riskScore,
    required this.riskLevel,
  });

  @override
  State<AnimatedRiskGauge> createState() => _AnimatedRiskGaugeState();
}

class _AnimatedRiskGaugeState extends State<AnimatedRiskGauge> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _needleAnimation;
  late final Animation<double> _textAnimation;
  late final Animation<double> _glowAnimation;
  double _lastHapticValue = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    
    _glowAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
    );

    _needleAnimation = Tween<double>(begin: 0, end: widget.riskScore / 1000.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.2, 1.0, curve: Curves.easeOutExpo)),
    );

    _textAnimation = Tween<double>(begin: 0, end: widget.riskScore / 1000.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 1.0, curve: Curves.easeOutCubic)),
    );

    _controller.addListener(() {
      if ((_needleAnimation.value - _lastHapticValue).abs() > 0.05) {
        HapticFeedback.selectionClick();
        _lastHapticValue = _needleAnimation.value;
      }
    });

    // Stagger slightly so other UI renders first
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _controller.forward().then((_) {
        if (mounted) HapticFeedback.mediumImpact();
      });
      }
    });
  }

  @override
  void didUpdateWidget(covariant AnimatedRiskGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.riskScore != widget.riskScore) {
      _lastHapticValue = 0.0;
      _needleAnimation = Tween<double>(begin: 0, end: widget.riskScore / 1000.0).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.2, 1.0, curve: Curves.easeOutExpo)),
      );
      _textAnimation = Tween<double>(begin: 0, end: widget.riskScore / 1000.0).animate(
        CurvedAnimation(parent: _controller, curve: const Interval(0.4, 1.0, curve: Curves.easeOutCubic)),
      );
      _controller.reset();
      _controller.forward().then((_) {
        if (mounted) HapticFeedback.mediumImpact();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getRiskColor() {
    switch (widget.riskLevel) {
      case RiskLevel.safe:
        return AppColors.success;
      case RiskLevel.low:
        return AppColors.primary;
      case RiskLevel.medium:
        return AppColors.warning;
      case RiskLevel.high:
      case RiskLevel.critical:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getRiskColor();
    
    return Container(
      height: 250,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Custom Paint Arc
          AnimatedBuilder(
            animation: _needleAnimation,
            builder: (context, child) {
              return AnimatedBuilder(
                animation: _glowAnimation,
                builder: (context, child) {
                  return CustomPaint(
                    size: const Size(200, 200),
                    painter: _GaugePainter(
                      progress: _needleAnimation.value,
                      color: color,
                      glowOpacity: _glowAnimation.value,
                    ),
                  );
                },
              );
            },
          ),
          
          // Inner Text
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder(
                animation: _textAnimation,
                builder: (context, child) {
                  return AnimatedBuilder(
                    animation: _glowAnimation,
                    builder: (context, child) {
                      return Text(
                        '${(_textAnimation.value * 1000).toInt()}',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(color: color.withValues(alpha: 0.5 * _glowAnimation.value), blurRadius: 10 * _glowAnimation.value),
                          ],
                        ),
                      );
                    }
                  );
                },
              ),
              const Text(
                'Risk Score',
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withValues(alpha: 0.5)),
                ),
                child: Text(
                  widget.riskLevel.name.toUpperCase(),
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress;
  final Color color;
  final double glowOpacity;

  _GaugePainter({required this.progress, required this.color, required this.glowOpacity});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2);
    const startAngle = 3 * pi / 4;
    const sweepAngle = 3 * pi / 2;

    // Background track
    final bgPaint = Paint()
      ..color = Colors.white10
      ..strokeWidth = 16
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
      
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    // Glow track
    if (glowOpacity > 0) {
      final glowPaint = Paint()
        ..color = color.withValues(alpha: 0.4 * glowOpacity)
        ..strokeWidth = 24
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle * progress,
        false,
        glowPaint,
      );
    }

    // Progress track
    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = 16
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color || oldDelegate.glowOpacity != glowOpacity;
  }
}
