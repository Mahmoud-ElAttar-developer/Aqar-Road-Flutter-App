import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';


class ProfileMenuCard extends StatelessWidget {
  const ProfileMenuCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.e2White),
        ),
        clipBehavior: Clip.antiAlias,
        child: DividerTheme(
          data: const DividerThemeData(
            color: AppColors.e2White,
            space: 1,
            thickness: 1,
          ),
          child: Column(children: children),
        ),
      ),
    );
  }
}
