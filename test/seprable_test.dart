import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seprable/seprable.dart';

void main() {
  testWidgets('SeparableSnackbar shows and disappears', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  SeparableSnackbar.show(
                    context: context,
                    title: 'Test Title',
                    message: 'Test Message',
                    duration: const Duration(seconds: 1),
                  );
                },
                child: const Text('Show'),
              );
            },
          ),
        ),
      ),
    );

    // Tap the button to show snackbar
    await tester.tap(find.text('Show'));
    await tester.pump(); // Trigger the build
    await tester.pump(
      const Duration(milliseconds: 100),
    ); // Start entry animation

    // Check if title and message are visible
    expect(find.text('Test Title'), findsOneWidget);
    expect(find.text('Test Message'), findsOneWidget);

    // Wait for the duration + animations to complete
    // Entry (500ms) + Duration (1s) + Exit (500ms) = 2s
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Should be gone
    expect(find.text('Test Title'), findsNothing);

    // Tap AGAIN to ensure no LateInitializationError occurs
    await tester.tap(find.text('Show'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Test Title'), findsOneWidget);

    // Wait for it to disappear again
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Test Title'), findsNothing);
  });
}
