import 'package:flutter/material.dart';

class CustomLinearProgressBar extends StatelessWidget {
  final double percentage; // e.g., 70 for 70%

  const CustomLinearProgressBar({
    super.key,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 3,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEBECEF), // background
        borderRadius: BorderRadius.circular(2),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: percentage / 100, // convert to 0.x
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF9735FE), // fill color
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }
}
