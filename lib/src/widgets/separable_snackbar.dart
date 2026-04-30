import 'package:flutter/material.dart';
import 'package:seprable/src/models/snackbar_type.dart';
import 'package:seprable/src/widgets/components/snackbar_widget.dart';

/// A utility class to show customizable snackbars using the Flutter Overlay system.
class SeparableSnackbar {
  /// Shows a snackbar with the given title and message.
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    SeparableSnackbarType type = SeparableSnackbarType.info,
    Duration duration = const Duration(seconds: 2),
    VoidCallback? onUndo,
  }) {
    final Color backgroundColor;
    switch (type) {
      case SeparableSnackbarType.error:
        backgroundColor = Colors.redAccent;
        break;
      case SeparableSnackbarType.debug:
        backgroundColor = Colors.blueGrey;
        break;
      case SeparableSnackbarType.info:
        backgroundColor = Colors.blueAccent;
        break;
      case SeparableSnackbarType.success:
        backgroundColor = Colors.green;
        break;
    }
    final overlay = Overlay.of(context);
    late final OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) => SeparableSnackbarWidget(
        title: title,
        message: message,
        color: backgroundColor,
        duration: duration,
        onUndo: onUndo,
        onDismissed: () => overlayEntry.remove(),
      ),
    );
    overlay.insert(overlayEntry);
  }
}
