import 'dart:math';
import 'package:flutter/material.dart';

class ParticleBurst extends StatefulWidget {
  final Offset startPosition;
  final VoidCallback onComplete;
  final String id = UniqueKey().toString();

  ParticleBurst({
    super.key,
    required this.startPosition,
    required this.onComplete,
  });

  @override
  State<ParticleBurst> createState() => _ParticleBurstState();
}

class _ParticleBurstState extends State<ParticleBurst>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Particle> particles;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              widget.onComplete();
            }
          })
          ..forward();

    final random = Random();
    particles = List.generate(15, (index) {
      final dx = (random.nextDouble() - 0.5) * 200;
      final dy = (random.nextDouble() - 0.5) * 200;
      final color =
          Colors.primaries[random.nextInt(Colors.primaries.length)].shade400;

      return _Particle(dx: dx, dy: dy, color: color);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.startPosition.dx,
      top: widget.startPosition.dy,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: particles.map((p) {
              return Transform.translate(
                offset: Offset(
                  p.dx * _controller.value,
                  p.dy * _controller.value,
                ),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: p.color,
                    shape: BoxShape.circle,
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _Particle {
  final double dx;
  final double dy;
  final Color color;

  _Particle({required this.dx, required this.dy, required this.color});
}
