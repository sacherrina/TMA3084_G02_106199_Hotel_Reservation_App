import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  testWidgets('EDEN Hotel Reservation App launches',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    expect(find.text('EDEN'), findsOneWidget);
    expect(find.text('EDEN HOTEL'), findsOneWidget);
    expect(find.text('Guest information'), findsOneWidget);
  });
}