
import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../widgets/app_ticket_tabs.dart';
import '../widgets/ticket_view.dart';
import '../widgets/hotel_view.dart';
import '../app_routes.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
      ),

      body: Column(
        children: [
          const SizedBox(height: 16),

          // Flight and Hotel tabs
          AppTicketTabs(
            selectedIndex: selectedTab,
            onChanged: (value) {
              setState(() {
                selectedTab = value;
              });
            },
          ),

          const SizedBox(height: 16),

          // Display flight or hotel results
          Expanded(
            child: selectedTab == 0
                ? ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: AppData.flights.length,
              itemBuilder: (context, index) {
                final flight = AppData.flights[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.ticketDetail,
                      arguments: index,
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 16,
                    ),
                    child: TicketView(
                      flight: flight,
                    ),
                  ),
                );
              },
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: AppData.hotels.length,
              itemBuilder: (context, index) {
                final hotel = AppData.hotels[index];

                return HotelView(
                  hotel: hotel,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.hotelDetail,
                      arguments: index,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
