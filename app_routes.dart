import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/all_tickets_screen.dart';
import 'screens/ticket_detail_screen.dart';
import 'screens/hotel_detail_screen.dart';

class AppRoutes {
  static const home = '/';
  static const search = '/search';
  static const tickets = '/tickets';
  static const ticketDetail = '/ticket-detail';
  static const hotelDetail = '/hotel-detail';

  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case search:
        return MaterialPageRoute(
          builder: (_) => const SearchScreen(),
        );

      case tickets:
        return MaterialPageRoute(
          builder: (_) => const AllTicketsScreen(),
        );

      case ticketDetail:
        final index = settings.arguments is int
            ? settings.arguments as int
            : 0;

        return MaterialPageRoute(
          builder: (_) => TicketDetailScreen(
            ticketIndex: index,
          ),
        );

      case hotelDetail:
        final index = settings.arguments is int
            ? settings.arguments as int
            : 0;

        return MaterialPageRoute(
          builder: (_) => HotelDetailScreen(
            hotelIndex: index,
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}