import 'package:flutter/material.dart';

import 'badge_container.dart';

enum PropertyStatusType { verified, forSale, underConstruction, verifiedIcon }

class PropertyStatusBadge extends StatelessWidget {
  final PropertyStatusType type;

  const PropertyStatusBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    switch (type) {
      // عقار موثوق
      case PropertyStatusType.verified:
        return const BadgeContainer(
          backgroundColor: Color(0xFF0B8F1A),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.rtl,
            children: [
              Icon(Icons.verified, color: Colors.white, size: 18),
              SizedBox(width: 5),
              Text('موثوق'),
            ],
          ),
        );

      // عقار للبيع
      case PropertyStatusType.forSale:
        return const BadgeContainer(
          backgroundColor: Color(0xFF0B8F1A),
          child: Text('للبيع'),
        );

      // عقار قيد الإنشاء
      case PropertyStatusType.underConstruction:
        return BadgeContainer(
          backgroundColor: const Color(0xFF1C2638),
          border: Border.all(color: const Color(0xFFB9A666)),
          child: const Text('قيد الإنشاء'),
        );

      // علامة التوثيق فقط
      case PropertyStatusType.verifiedIcon:
        return const Icon(Icons.verified, color: Color(0xFF0B8F1A), size: 20);
    }
  }
}
