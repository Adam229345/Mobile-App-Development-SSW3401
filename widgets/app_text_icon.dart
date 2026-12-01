import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

class AppTextIcon extends StatelessWidget {
  final IconData icon;
  final String text;

  const AppTextIcon({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 17, color: AppStyles.muted),
        const SizedBox(width: 6),
        Text(text),
      ],
    );
  }
}