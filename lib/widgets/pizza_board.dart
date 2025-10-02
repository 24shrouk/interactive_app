import 'package:flutter/material.dart';
import '../models/topping.dart';
import '../models/target_spot.dart';

class PizzaBoard extends StatelessWidget {
  final double size;
  final List<Topping> toppings;
  final List<TargetSpot> targets;
  final void Function(String, String, Offset) onAccept;

  const PizzaBoard({
    super.key,
    required this.size,
    required this.toppings,
    required this.targets,
    required this.onAccept,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        ClipOval(
          child: Image.asset(
            "assets/images/pizza_base.jpg",
            width: size,
            height: size,
            fit: BoxFit.cover,
          ),
        ),

        ...targets.map((spot) {
          final center = Offset(
            size * spot.relativeCenter.dx,
            size * spot.relativeCenter.dy,
          );
          final radius = size * spot.radiusFactor;

          return Positioned(
            left: center.dx - radius,
            top: center.dy - radius,
            width: radius * 2,
            height: radius * 2,
            child: DragTarget<String>(
              onAcceptWithDetails: (details) {
                onAccept(details.data, spot.id, details.offset);
              },
              builder: (context, candidateData, rejectedData) {
                return Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.transparent),
                  ),
                );
              },
            ),
          );
        }),

        // المكونات اللي اتسحبت واتحطت صح
        ...toppings.where((t) => t.placed).map((t) {
          final spot = targets.firstWhere((s) => s.id == t.targetId);
          final center = Offset(
            size * spot.relativeCenter.dx,
            size * spot.relativeCenter.dy,
          );
          return Positioned(
            left: center.dx - 24,
            top: center.dy - 24,
            child: Image.asset(t.imagePath, width: 48, height: 48),
          );
        }),
      ],
    );
  }
}
