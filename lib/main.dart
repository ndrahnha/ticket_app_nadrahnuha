import 'package:flutter/material.dart';
import 'base/bottom_nav_bar.dart';
import 'screens/all_hotels.dart';
import 'screens/all_tickets.dart';
import 'screens/hotel_detail.dart';
import 'screens/ticket_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        "/": (context) => const BottomNavBar(),
        "/all_tickets": (context) => const AllTickets(),
        "/hotel_detail": (context) => const HotelDetail(),
        "/all_hotels": (context) => const AllHotels(),
        "/ticket_screen": (context) => const TicketScreen(),
      },
    );
  }
}