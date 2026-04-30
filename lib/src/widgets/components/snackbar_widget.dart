import 'package:flutter/material.dart';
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
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
      reverseDuration: const Duration(milliseconds: 500),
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
    Future.delayed(widget.duration, () {
      if (mounted) {
        _dismissSnackBar();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _dismissSnackBar() async {
    await _controller.reverse();
    if (mounted) {
      widget.onDismissed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 16,
      right: 16,
      bottom: 24,
      child: SlideTransition(
        position: _offsetAnimation,
        child: Material(
          elevation: 6,
          borderRadius: BorderRadius.circular(6),
          color: widget.color.withValues(alpha: 0.8),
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
                      Gap(2),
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
                if (widget.onUndo != null) ...[
                  TextButton(
                    onPressed: () {
                      widget.onUndo!();
                      _dismissSnackBar();
                    },
                    child: const Text(
                      "UnMake",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ] else ...[
                  GestureDetector(
                    onTap: _dismissSnackBar,
                    behavior: HitTestBehavior.translucent,
                    child: Container(
                      padding: EdgeInsets.all(6),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
