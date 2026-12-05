import 'package:flutter/material.dart';

class Reusablecard extends StatelessWidget {
  const Reusablecard({
    super.key,
    required this.color,
    this.cardchild,
    this.onPress,
  });

  final Color color;
  final Widget? cardchild;
  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        height: 200.0,
        width: 170.0,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10.0),
        ),
        margin: const EdgeInsets.all(15.0),
        child: cardchild,
      ),
    );
  }
}
