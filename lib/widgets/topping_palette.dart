import 'package:flutter/material.dart';
import '../models/topping.dart';
import 'draggable_topping.dart';

class ToppingPalette extends StatelessWidget {
  final List<Topping> toppings;

  const ToppingPalette({super.key, required this.toppings});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: toppings
          .map((t) => DraggableTopping(topping: t, disabled: t.placed))
          .toList(),
    );
  }
}
