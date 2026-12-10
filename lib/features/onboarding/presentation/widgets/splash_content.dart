import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({
    super.key,
    required this.circleDiameter,
    required this.logoOpacity,
    required this.logoScale,
  });

  final double circleDiameter;
  final double logoOpacity;
  final double logoScale;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: AppColors.darkerBlue,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: circleDiameter,
              height: circleDiameter,
              decoration: const BoxDecoration(
                color: AppColors.splashBG,
                shape: BoxShape.circle,
              ),
            ),
            Opacity(
              opacity: logoOpacity,
              child: Transform.scale(
                scale: logoScale,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
