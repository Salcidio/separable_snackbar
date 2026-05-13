import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class SeparableSnackbarWidget extends StatefulWidget {
  final String title;
  final String message;
  final Duration duration;
  final Color color;
  final VoidCallback onDismissed;
  final VoidCallback? onUndo;

  const SeparableSnackbarWidget({
    super.key,
    required this.title,
    required this.message,
    required this.color,
    required this.duration,
    required this.onDismissed,
    this.onUndo,
  });
  @override
  State<SeparableSnackbarWidget> createState() => _SeparableSnackbarState();
}

class _SeparableSnackbarState extends State<SeparableSnackbarWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  Timer? _dissmissTimer;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
      reverseDuration: const Duration(milliseconds: 800),
    );
    _offsetAnimation =
        Tween<Offset>(begin: const Offset(0, 3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeOut,
            reverseCurve: Curves.easeInBack,
          ),
        );
    _controller.forward();
    _startTimer();
    HapticFeedback.lightImpact();
  }

  void _startTimer() {
    _dissmissTimer?.cancel();
    _dissmissTimer = Timer(widget.duration, () {
      if (mounted) _dismissSnackBar();
    });
  }

  Future<void> _dismissSnackBar() async {
    await _controller.reverse();
    if (mounted) {
      widget.onDismissed();
    }
  }

  void _pauseTimer() {
    _dissmissTimer?.cancel();
  }

  @override
  void dispose() {
    _dissmissTimer?.cancel();
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 16,
      right: 16,
      bottom: 24,
      child: GestureDetector(
        onTapDown: (details) => _pauseTimer(),
        onTapUp: (details) => _startTimer(),
        onPanEnd: (details) => _startTimer(),
        onPanDown: (details) => _pauseTimer(),

        child: SlideTransition(
          position: _offsetAnimation,
          child: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(6),
            color: widget.color.withValues(alpha: 1),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              child: Row(
                children: [
                  const Gap(12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                        const Gap(2),
                        Text(
                          widget.message,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(12),
                  GestureDetector(
                    onTap: _dismissSnackBar,
                    behavior: HitTestBehavior.translucent,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
