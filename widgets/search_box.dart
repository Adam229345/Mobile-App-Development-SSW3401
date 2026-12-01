import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

class SearchBox extends StatelessWidget {
  final String hint;
  final VoidCallback? onTap;

  const SearchBox({
    super.key,
    this.hint = 'Where would you like to go?',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(
                Icons.search,
                color: AppStyles.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(hint),
              ),
              const Icon(Icons.tune),
            ],
          ),
        ),
      ),
    );
  }
}