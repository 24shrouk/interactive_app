import 'package:flutter/material.dart';
import '../models/topping.dart';
import '../models/target_spot.dart';
import '../widgets/pizza_board.dart';
import '../widgets/topping_palette.dart';
import '../widgets/particle_burst.dart';
import '../services/sound_service.dart';

class PizzaBuilderPage extends StatefulWidget {
  const PizzaBuilderPage({super.key});

  @override
  State<PizzaBuilderPage> createState() => _PizzaBuilderPageState();
}

class _PizzaBuilderPageState extends State<PizzaBuilderPage> {
  final List<Topping> _toppings = [
    Topping(
      id: "cheese",
      label: "Cheese",
      imagePath: "assets/images/cheese.png",
      targetId: "spot1",
    ),
    Topping(
      id: "tomato",
      label: "Tomato",
      imagePath: "assets/images/tomato.png",
      targetId: "spot2",
    ),
    Topping(
      id: "olive",
      label: "Olive",
      imagePath: "assets/images/ovile.png",
      targetId: "spot3",
    ),
    Topping(
      id: "pepperoni",
      label: "Pepperoni",
      imagePath: "assets/images/pepperoni.png",
      targetId: "spot4",
    ),
  ];

  final List<TargetSpot> _spots = [
    TargetSpot(
      id: "spot1",
      relativeCenter: Offset(0.4, 0.4),
      radiusFactor: 0.1,
    ),
    TargetSpot(
      id: "spot2",
      relativeCenter: Offset(0.6, 0.3),
      radiusFactor: 0.1,
    ),
    TargetSpot(
      id: "spot3",
      relativeCenter: Offset(0.5, 0.6),
      radiusFactor: 0.1,
    ),
    TargetSpot(
      id: "spot4",
      relativeCenter: Offset(0.7, 0.55),
      radiusFactor: 0.1,
    ),
  ];

  final List<ParticleBurst> _bursts = [];
  final SoundService _soundService = SoundService();

  void _handleAccept(String toppingId, String spotId, Offset pos) async {
    final topping = _toppings.firstWhere(
      (t) => t.id == toppingId,
      orElse: () => throw "",
    );
    if (topping.targetId == spotId) {
      setState(() {
        topping.placed = true;
        _bursts.add(
          ParticleBurst(
            startPosition: pos,
            onComplete: () {
              setState(() => _bursts.removeWhere((b) => b.id == topping.id));
            },
          ),
        );
      });
      _soundService.playSuccess();
    } else {
      _soundService.playFail();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("❌ Wrong spot! Try again")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final pizzaSize = MediaQuery.of(context).size.width * 0.7;

    return Scaffold(
      appBar: AppBar(title: const Text("🍕 Build Your Pizza")),
      body: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 20),
              PizzaBoard(
                size: pizzaSize,
                toppings: _toppings,
                targets: _spots,
                onAccept: _handleAccept,
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: ToppingPalette(toppings: _toppings),
                ),
              ),
            ],
          ),
          // 🟢 مؤثرات الاحتفال
          ..._bursts,
        ],
      ),
    );
  }
}
