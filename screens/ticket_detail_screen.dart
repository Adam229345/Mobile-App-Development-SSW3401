import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/ticket_view.dart';
class TicketDetailScreen extends StatelessWidget {
  final int ticketIndex;

  const TicketDetailScreen({
    super.key,
    required this.ticketIndex,
  });

  @override
  Widget build(BuildContext context) {
    final flight = AppData.flights[ticketIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticket Details'),
      ),
      body: Column(
        children: [
          TicketView(flight: flight),
          Text('Passenger information'),
          Text('Flight: ${flight['flight']}'),
          Text('Gate: ${flight['gate']}'),
          Text('Seat: ${flight['seat']}'),
        ],
      ),
    );
  }
}