import 'package:flutter/material.dart';

class BadgeContainer extends StatelessWidget {
  final Color backgroundColor;
  final BoxBorder? border;
  final Widget child;

  const BadgeContainer({
    super.key,
    required this.backgroundColor,
    required this.child,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: border,
      ),
      child: DefaultTextStyle(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        child: child,
      ),
    );
  }
}