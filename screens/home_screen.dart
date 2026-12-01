import 'package:flutter/material.dart';
import '../utils/app_styles.dart';
import '../widgets/search_box.dart';
import '../widgets/hotel_view.dart';
import '../data/app_data.dart';
import '../app_routes.dart';
import '../widgets/ticket_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Where to next?',
              style: AppStyles.heading,
            ),

            const SizedBox(height: 20),

            SearchBox(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.search,
                );
              },
            ),

            const SizedBox(height: 20),

            TicketView(
              flight: AppData.flights[0],
            ),

            HotelView(
              hotel: AppData.hotels[0],
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.hotelDetail,
                  arguments: 0,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}