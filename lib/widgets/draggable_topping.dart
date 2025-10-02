import 'package:flutter/material.dart';
import '../models/topping.dart';

class DraggableTopping extends StatelessWidget {
  final Topping topping;
  final bool disabled;

  const DraggableTopping({
    super.key,
    required this.topping,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final widget = Column(
      children: [
        Image.asset(topping.imagePath, width: 56, height: 56),
        const SizedBox(height: 4),
        Text(topping.label, style: const TextStyle(fontSize: 12)),
      ],
    );

    if (disabled) return Opacity(opacity: 0.4, child: widget);

    return Draggable<String>(
      data: topping.id,
      feedback: Image.asset(topping.imagePath, width: 64, height: 64),
      childWhenDragging: Opacity(opacity: 0.3, child: widget),
      child: widget,
    );
  }
}
