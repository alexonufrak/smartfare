import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartfare_app/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SmartFareApp());

    // Verify that the splash screen shows SmartFare text
    expect(find.text('SmartFare'), findsOneWidget);
    expect(find.text('Ride Smart, Save More'), findsOneWidget);
  });
}