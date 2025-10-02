class Topping {
  final String id;
  final String label;
  final String imagePath;
  final String targetId;
  bool placed;

  Topping({
    required this.id,
    required this.label,
    required this.imagePath,
    required this.targetId,
    this.placed = false,
  });
}
