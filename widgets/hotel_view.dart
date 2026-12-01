import 'package:flutter/material.dart';
class HotelView extends StatelessWidget {
  final Map<String, dynamic> hotel;
  final VoidCallback onTap;

  const HotelView({
    super.key,
    required this.hotel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              hotel['image'],
              height: 155,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Text(hotel['name']),
            Text(hotel['location']),
            Text('RM ${hotel['price']} / night'),
          ],
        ),
      ),
    );
  }
}