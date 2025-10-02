import 'package:flutter/material.dart';

class TargetSpot {
  final String id;
  final Offset relativeCenter;
  final double radiusFactor;

  TargetSpot({
    required this.id,
    required this.relativeCenter,
    required this.radiusFactor,
  });
}
