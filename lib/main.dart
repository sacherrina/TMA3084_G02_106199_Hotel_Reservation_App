import 'package:flutter/material.dart';
import 'booking_form_page.dart';

void main() {
  runApp(const HotelReservationApp());
}

class HotelReservationApp extends StatelessWidget {
  const HotelReservationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hotel Reservation App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFE8E5D9),
        colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF69734D),
        brightness: Brightness.light,
    ),
   fontFamily: 'Roboto',
),

      home: const BookingFormPage(),
    );
  }
}
