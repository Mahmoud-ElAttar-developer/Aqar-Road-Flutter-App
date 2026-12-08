import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomPropertyFeature extends StatelessWidget {
  final String iconPath;
  final String text;

  const CustomPropertyFeature({
    super.key,
    required this.iconPath,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          iconPath,
          width: 20,
          height: 20,
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1C2638),
          ),
        ),
      ],
    );
  }
}