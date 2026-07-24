import 'package:flutter/material.dart';
import 'package:sentinelpay_ai/core/constants/app_colors.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/models/analysis_trace.dart';

class AnalysisTimelineView extends StatefulWidget {
  final List<AnalysisTrace> traces;

  const AnalysisTimelineView({super.key, required this.traces});

  @override
  State<AnalysisTimelineView> createState() => _AnalysisTimelineViewState();
}

class _AnalysisTimelineViewState extends State<AnalysisTimelineView> {
  // We'll reveal items progressively based on an index
  int _visibleCount = 0;

  @override
  void initState() {
    super.initState();
    _startProgressiveReveal();
  }

  void _startProgressiveReveal() async {
    for (int i = 0; i < widget.traces.length; i++) {
      // Simulate "AI thinking" step-by-step
      await Future.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;
      setState(() {
        _visibleCount = i + 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(widget.traces.length, (index) {
          final isVisible = index < _visibleCount;
          final isLast = index == widget.traces.length - 1;
          final trace = widget.traces[index];

          return AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: isVisible ? 1.0 : 0.2, // Show skeleton/faded if not reached
            child: _buildTimelineTile(trace, isLast, isVisible),
          );
        }),
      ),
    );
  }

  Widget _buildTimelineTile(AnalysisTrace trace, bool isLast, bool isActive) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Line and Dot
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? AppColors.primary : Colors.white24,
                  boxShadow: isActive
                      ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.5), blurRadius: 8)]
                      : null,
                ),
                child: isActive ? const Icon(Icons.check, size: 10, color: Colors.white) : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isActive ? AppColors.primary.withValues(alpha: 0.5) : Colors.white10,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        trace.title,
                        style: TextStyle(
                          color: isActive ? Colors.white : Colors.white54,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (isActive)
                        Text(
                          '${trace.durationMs}ms',
                          style: const TextStyle(color: Colors.white54, fontSize: 12),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isActive ? trace.description : 'Awaiting analysis...',
                    style: TextStyle(color: isActive ? Colors.white70 : Colors.white24, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
