import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../utils/app_styles.dart';
class HotelDetailScreen extends StatelessWidget {
  final int hotelIndex;

  const HotelDetailScreen({
    super.key,
    required this.hotelIndex,
  });

  @override
  Widget build(BuildContext context) {
    final hotel = AppData.hotels[hotelIndex];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 270,
            pinned: true,
            title: const Text('Hotel Details'),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                hotel['image'],
                fit: BoxFit.cover,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel['name'],
                    style: AppStyles.heading,
                  ),
                  Text(hotel['location']),
                  Text('RM ${hotel['price']} / night'),
                  const SizedBox(height: 20),
                  Text(hotel['description']),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}