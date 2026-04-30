import 'package:flutter/material.dart';
import 'package:seprable/src/models/snackbar_type.dart';
import 'package:seprable/src/widgets/components/snackbar_widget.dart';

/// A utility class to show customizable snackbars using the Flutter Overlay system.
class SeparableSnackbar {
  static late final Color _backgroundColor;

  /// Shows a snackbar with the given [title] and [message].
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    SeparableSnackbarType type = SeparableSnackbarType.info,
    Duration duration = const Duration(milliseconds: 500),
    VoidCallback? onUndo,
  }) {
    switch (type) {
      case SeparableSnackbarType.error:
        _backgroundColor = Colors.redAccent;
        break;
      case SeparableSnackbarType.debug:
        _backgroundColor = Colors.blueGrey;
        break;
      case SeparableSnackbarType.info:
        _backgroundColor = Colors.blueAccent;
        break;
      case SeparableSnackbarType.success:
        _backgroundColor = Colors.green;
        break;
    }
    final overlay = Overlay.of(context);
    late final OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) => SeparableSnackbarWidget(
        title: title,
        message: message,
        color: _backgroundColor,
        duration: duration,
        onUndo: onUndo,
        onDismissed: () => overlayEntry.remove(),
      ),
    );
    overlay.insert(overlayEntry);
  }
}
