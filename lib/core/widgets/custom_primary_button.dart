import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';

// Defines the available button sizes.
enum CustomButtonSize { small, large }

// Defines the icon position relative to the text.
enum CustomButtonIconPosition { left, right }

/// Reusable button.
///
/// Colors should be selected from AppColors according to the Figma design.
class CustomPrimaryButton extends StatelessWidget {
  const CustomPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
    this.hoverColor,
    this.pressedColor,
    this.disabledTextColor = AppColors.colorTextSecondary,
    this.disabledBorderColor,
    this.width,
    this.height,
    this.borderRadius,
    this.size = CustomButtonSize.large,
    this.icon,
    this.iconPosition = CustomButtonIconPosition.left,
    this.isLoading = false,
    this.isEnabled = true,
  });

  // Button content and action.
  final String text;
  final VoidCallback? onPressed;

  // Button colors.
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;

  // Optional hover / pressed colors.
  final Color? hoverColor;
  final Color? pressedColor;

  // Disabled state colors.
  final Color disabledTextColor;
  final Color? disabledBorderColor;

  // Button dimensions.
  final double? width;
  final double? height;
  final double? borderRadius;

  // Button size.
  final CustomButtonSize size;

  // Optional icon.
  final IconData? icon;
  final CustomButtonIconPosition iconPosition;

  // Loading state.
  final bool isLoading;

  // Enabled / disabled state.
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    // Check whether the button is disabled.
    final bool isDisabled = !isEnabled || onPressed == null;

    // Show disabled colors only when not loading.
    final bool showDisabled = isDisabled && !isLoading;

    // Prevent pressing while disabled or loading.
    final bool canPress = !isDisabled && !isLoading;

    // Disabled buttons always have a white background.
    final Color effectiveBackgroundColor = showDisabled
        ? Colors.white
        : backgroundColor;

    // Text and icon use the same color.
    final Color effectiveTextColor = showDisabled
        ? disabledTextColor
        : textColor;

    // Disabled border matches the text color.
    final Color? effectiveBorderColor = showDisabled
        ? (disabledBorderColor ?? effectiveTextColor)
        : borderColor;

    // Set the default height based on button size.
    final double buttonHeight =
        height ?? (size == CustomButtonSize.small ? 36 : 48);

    // Set the default corner radius.
    final double buttonRadius = borderRadius ?? 8;

    // Set text and icon sizes based on button size.
    final double contentSize = size == CustomButtonSize.small ? 12 : 14;
    final double iconSize = size == CustomButtonSize.small ? 16 : 18;

    // Show a border for outlined or disabled buttons.
    final bool showBorder = borderColor != null || showDisabled;

    return SizedBox(
      width: width,
      height: buttonHeight,
      child: Material(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(buttonRadius),
        child: InkWell(
          // Ignore taps while loading or disabled.
          onTap: canPress ? onPressed : null,
          borderRadius: BorderRadius.circular(buttonRadius),
          hoverColor: hoverColor,
          highlightColor: pressedColor,
          splashColor: pressedColor,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(buttonRadius),
              border: showBorder
                  ? Border.all(
                      color: effectiveBorderColor ?? effectiveTextColor,
                      width: 1,
                    )
                  : null,
            ),
            child: Center(
              child: isLoading
                  ? CustomLoadingIndicator(
                      size: 20,
                      strokeWidth: 2,
                      color: effectiveTextColor,
                      center: false,
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (icon != null &&
                            iconPosition == CustomButtonIconPosition.left) ...[
                          Icon(icon, color: effectiveTextColor, size: iconSize),
                          const SizedBox(width: 8),
                        ],

                        Text(
                          text,
                          style: AppTextStyles.cairoFont14TxtBtn1SemiBoldW600(
                            color: effectiveTextColor,
                            fontSize: contentSize,
                          ),
                        ),

                        if (icon != null &&
                            iconPosition == CustomButtonIconPosition.right) ...[
                          const SizedBox(width: 8),
                          Icon(icon, color: effectiveTextColor, size: iconSize),
                        ],
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
