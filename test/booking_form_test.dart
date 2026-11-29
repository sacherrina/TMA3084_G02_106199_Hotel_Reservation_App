
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';

void main() {
  testWidgets('Booking form displays required fields', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: BookingFormPage(),
      ),
    );

    expect(find.text('Guest name'), findsOneWidget);
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.text('Choose check-in date'), findsOneWidget);
    expect(find.text('Reserve your stay'), findsNWidgets(2));
  });

  testWidgets('Booking form displays room preferences', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: BookingFormPage(),
      ),
    );

    expect(find.text('Single'), findsOneWidget);
    expect(find.text('Double'), findsOneWidget);
    expect(find.text('Family'), findsOneWidget);
  });

  testWidgets('Booking form displays breakfast and policy options',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: BookingFormPage(),
      ),
    );

    expect(find.text('Include breakfast'), findsOneWidget);
    expect(find.text('I accept the hotel policy'), findsOneWidget);
    expect(find.byType(SwitchListTile), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsOneWidget);
  });
}
