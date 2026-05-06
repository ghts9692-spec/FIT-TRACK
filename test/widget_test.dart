// This is a basic Flutter widget test for FitTrack Pro.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fit_track/main.dart';

void main() {
  testWidgets('FitTrack App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FitTrackApp());

    // Verify that the app initializes and we can find common elements.
    // The app should navigate to login screen initially (no auth state).
    // Look for material widgets that are part of the app structure.
    expect(find.byType(MaterialApp), findsOneWidget);
    
    // Pump a few frames to allow navigation to settle
    await tester.pumpAndSettle();
  });

  testWidgets('App structure test', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const FitTrackApp());
    
    // Wait for initial navigation
    await tester.pumpAndSettle();
    
    // Verify the app has a scaffold (main layout structure)
    expect(find.byType(Scaffold), findsWidgets);
  });
}
