import 'package:flutter/material.dart';
import '../utils/app_styles.dart';
class TicketView extends StatelessWidget {
  final Map<String, dynamic> flight;

  const TicketView({
    super.key,
    required this.flight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: AppStyles.primary,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                Text(
                  flight['from'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                  ),
                ),
                const Expanded(
                  child: Icon(
                    Icons.flight,
                    color: Colors.white,
                  ),
                ),
                Text(
                  flight['to'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('DATE: ${flight['date']}'),
                Text('TIME: ${flight['time']}'),
                Text('SEAT: ${flight['seat']}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}