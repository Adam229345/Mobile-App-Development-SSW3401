import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

class FindTickets extends StatelessWidget {
  final VoidCallback onPressed;

  const FindTickets({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.flight_takeoff),
        label: const Text('Find tickets'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppStyles.orange,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}