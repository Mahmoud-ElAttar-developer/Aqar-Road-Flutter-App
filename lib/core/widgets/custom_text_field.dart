import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

// Defines the input type (controls keyboard, formatters and behavior).
enum CustomTextFieldType { text, email, password, phone, number }

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.type = CustomTextFieldType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.errorText,
    this.textInputAction,
    this.autovalidateMode,
    this.enabled = true,
    this.maxLines = 1,
    this.minLines,
    this.textAlign = TextAlign.start,
    this.borderRadius = 8,
    this.fillColor = AppColors.lightGrey,
    this.disabledFillColor = AppColors.darkGrey,
    this.borderColor = Colors.transparent, // no visible border by default
    this.focusedBorderColor = AppColors.normalBlue,
    this.errorBorderColor = AppColors.redColor,
  });

  // Field content and behavior.
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final CustomTextFieldType type;
  final bool enabled;
  final int maxLines;

  // Minimum visible lines (use with maxLines for multi-line fields).
  final int? minLines;

  // Text alignment inside the field (e.g. center for number fields).
  final TextAlign textAlign;

  // Texts.
  final String? label;
  final String? hint;

  // Optional prefix / suffix. (For password fields the suffix is the
  // show/hide button, so [suffixIcon] is ignored.)
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  // Validation and callbacks.
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? errorText;
  final TextInputAction? textInputAction;
  final AutovalidateMode? autovalidateMode;

  // Styling.
  final double borderRadius;
  final Color fillColor;
  final Color disabledFillColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color errorBorderColor;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  // Password visibility (true = text is hidden).
  bool _obscureText = true;

  bool get _isPassword => widget.type == CustomTextFieldType.password;
  bool get _isEmail => widget.type == CustomTextFieldType.email;

  // Keyboard type based on the input type.
  TextInputType get _keyboardType {
    switch (widget.type) {
      case CustomTextFieldType.email:
        return TextInputType.emailAddress;
      case CustomTextFieldType.phone:
        return TextInputType.phone;
      case CustomTextFieldType.password:
        return TextInputType.visiblePassword;
      case CustomTextFieldType.number:
        return TextInputType.number;
      case CustomTextFieldType.text:
        return TextInputType.text;
    }
  }

  // Input formatters based on the input type.
  List<TextInputFormatter>? get _inputFormatters {
    switch (widget.type) {
      case CustomTextFieldType.phone:
        // Digits (and an optional + sign) only.
        return [FilteringTextInputFormatter.allow(RegExp(r'[0-9+]'))];
      case CustomTextFieldType.email:
        // Emails never contain spaces.
        return [FilteringTextInputFormatter.deny(RegExp(r'\s'))];
      case CustomTextFieldType.number:
        // Digits only.
        return [FilteringTextInputFormatter.digitsOnly];
      default:
        return null;
    }
  }

  // Builds a border with the given color (used for all states).
  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: BorderSide(color: color, width: 1),
    );
  }

  // Show/hide button for password fields.
  Widget _buildPasswordToggle() {
    return IconButton(
      onPressed: () => setState(() => _obscureText = !_obscureText),
      icon: Icon(
        _obscureText
            ? Icons.visibility_off_outlined
            : Icons.visibility_outlined,
        color: AppColors.colorTextSecondary,
        size: 20,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget? suffix = _isPassword
        ? _buildPasswordToggle()
        : widget.suffixIcon;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label above the field.
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: AppTextStyles.cairoFont14SecondaryMediumW500(
              color: AppColors.colorTextPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.v8),
        ],

        TextFormField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          enabled: widget.enabled,
          keyboardType: _keyboardType,
          inputFormatters: _inputFormatters,
          textInputAction: widget.textInputAction,
          autovalidateMode: widget.autovalidateMode,
          validator: widget.validator,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onFieldSubmitted,
          // Password: hidden text and no suggestions / autocorrect.
          obscureText: _isPassword && _obscureText,
          obscuringCharacter: '*',
          autocorrect: !(_isPassword || _isEmail),
          enableSuggestions: !_isPassword,
          // obscureText requires a single line.
          maxLines: _isPassword ? 1 : widget.maxLines,
          minLines: _isPassword ? null : widget.minLines,
          textAlign: widget.textAlign,
          style: AppTextStyles.cairoFont14PrimaryRegularW400(height: 1.4),
          decoration: InputDecoration(
            hintText: widget.hint,
            // Smaller grey hint, as in the Figma design.
            hintStyle: AppTextStyles.cairoFont14SecondaryMediumW500(
              fontSize: 12,
              height: 1.4,
            ),
            errorText: widget.errorText,
            errorStyle: AppTextStyles.cairoFont10SecondaryMediumW500(
              color: widget.errorBorderColor,
              fontSize: 12,
              height: 1.4,
            ),
            prefixIcon: widget.prefixIcon,
            suffixIcon: suffix,
            filled: true,
            fillColor: widget.enabled
                ? widget.fillColor
                : widget.disabledFillColor,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: 14,
            ),
            // Default / focused / error / disabled borders.
            border: _border(widget.borderColor),
            enabledBorder: _border(widget.borderColor),
            disabledBorder: _border(widget.borderColor),
            focusedBorder: _border(widget.focusedBorderColor),
            errorBorder: _border(widget.errorBorderColor),
            focusedErrorBorder: _border(widget.errorBorderColor),
          ),
        ),
      ],
    );
  }
}
