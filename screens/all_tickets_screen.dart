import 'package:flutter/material.dart';
import '../app_routes.dart';
import '../data/app_data.dart';
import '../utils/app_styles.dart';
import '../widgets/ticket_view.dart';

class AllTicketsScreen extends StatelessWidget {
  const AllTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All flights'), backgroundColor: AppStyles.background),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: AppData.flights.length,
        itemBuilder: (context, index) => GestureDetector(
          onTap: () => Navigator.pushNamed(context, AppRoutes.ticketDetail, arguments: index),
          child: TicketView(flight: AppData.flights[index]),
        ),
      ),
    );
  }
}
