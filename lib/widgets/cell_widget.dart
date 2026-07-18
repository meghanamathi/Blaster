import 'package:flutter/material.dart';

class CellWidget extends StatelessWidget {
  final bool isFilled;
  final bool isHighlighted;

  const CellWidget({
    super.key,
    required this.isFilled,
    required this.isHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    Color color;

    if (isFilled) {
      color = Colors.blue;
    } else if (isHighlighted) {
      color = Colors.lightBlueAccent;
    } else {
      color = Colors.grey.shade300;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
