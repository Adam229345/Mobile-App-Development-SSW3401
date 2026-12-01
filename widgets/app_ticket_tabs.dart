import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

class AppTicketTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const AppTicketTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => onChanged(0),
            child: const Text('Flights'),
          ),
        ),
        Expanded(
          child: ElevatedButton(
            onPressed: () => onChanged(1),
            child: const Text('Hotels'),
          ),
        ),
      ],
    );
  }
}