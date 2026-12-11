import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_font_family.dart';

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 74,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.lightGrey.withValues(alpha: 0.25),
                shape: BoxShape.circle,
              ),
              child: IconTheme(
                data: const IconThemeData(
                  size: 20,
                  color: AppColors.normalBlue,
                ),
                child: icon,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.start,
                style: const TextStyle(
                  fontFamily: AppFontFamily.cairoBold,
                  fontSize: 12,
                  color: AppColors.colorTextPrimary,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Icon(
              Icons.chevron_right,
              size: 20,
              color: AppColors.colorTextSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
