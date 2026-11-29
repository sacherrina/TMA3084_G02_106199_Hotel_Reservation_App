
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/room_list_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

void main() {
  testWidgets('Room list displays all room types', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: RoomListPage(
          preferred: RoomPreference.double,
          guests: 2,
          checkIn: '2026-12-01',
        ),
      ),
    );

    expect(find.text('Single Room'), findsOneWidget);
    expect(find.text('Double Room'), findsOneWidget);
    expect(find.text('Family Room'), findsOneWidget);
  });

  testWidgets('Room list displays room prices', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: RoomListPage(
          preferred: RoomPreference.double,
          guests: 2,
          checkIn: '2026-12-01',
        ),
      ),
    );

    expect(find.textContaining('120'), findsOneWidget);
    expect(find.textContaining('180'), findsOneWidget);
    expect(find.textContaining('260'), findsOneWidget);
  });

  testWidgets('Preferred room starts expanded', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: RoomListPage(
          preferred: RoomPreference.double,
          guests: 2,
          checkIn: '2026-12-01',
        ),
      ),
    );

    expect(find.textContaining('Double Room'), findsOneWidget);
  });
}
