
import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';

// Validates the phone number using its selected country code.
typedef PhoneFieldValidator = String? Function(
  String? value,
  String countryCode,
);

class CustomPhoneField extends StatefulWidget {
  const CustomPhoneField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.validator,
    this.onChanged,
    this.onCountryCodeChanged,
    this.initialCountryCode = '+20',
    this.selectedCountryCode,
    this.countryCodes = const ['+20', '+966', '+971', '+965'],
    this.fillColor = AppColors.lightGrey,
    this.borderRadius = 8,
    this.codeBoxWidth = 78,
    this.height = 48,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final PhoneFieldValidator? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCountryCodeChanged;

  final String initialCountryCode;

  // Used when the parent controls the selected country code.
  final String? selectedCountryCode;

  final List<String> countryCodes;

  final Color fillColor;
  final double borderRadius;
  final double codeBoxWidth;
  final double height;

  @override
  State<CustomPhoneField> createState() => _CustomPhoneFieldState();
}

class _CustomPhoneFieldState extends State<CustomPhoneField> {
  late String _selectedCode = widget.initialCountryCode;

  String get _currentCode =>
      widget.selectedCountryCode ?? _selectedCode;

  String? _detectCountryCode(String phone) {
    final normalizedPhone = phone.trim();

    if (normalizedPhone.startsWith('+')) {
      final matchingCodes = widget.countryCodes
          .where((code) => normalizedPhone.startsWith(code))
          .toList()
        ..sort((a, b) => b.length.compareTo(a.length));

      if (matchingCodes.isNotEmpty) {
        return matchingCodes.first;
      }
    }

    if (RegExp(r'^01[0125]').hasMatch(normalizedPhone) &&
        widget.countryCodes.contains('+20')) {
      return '+20';
    }

    return null;
  }

  void _updateCountryCode(String code) {
    if (code == _currentCode) return;

    // Keep local state only for screens that do not use Cubit control.
    if (widget.selectedCountryCode == null) {
      setState(() {
        _selectedCode = code;
      });
    }

    widget.onCountryCodeChanged?.call(code);
  }

  void _handlePhoneChanged(String value) {
    final detectedCode = _detectCountryCode(value);

    if (detectedCode != null) {
      _updateCountryCode(detectedCode);
    }

    widget.onChanged?.call(value);
  }

  Widget _buildCodeBox() {
    return Container(
      width: widget.codeBoxWidth,
      height: widget.height,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.s8),
      decoration: BoxDecoration(
        color: widget.fillColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _currentCode,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.colorTextSecondary,
            size: 20,
          ),
          style: AppTextStyles.cairoFont14PrimaryRegularW400(),
          items: widget.countryCodes
              .map(
                (code) => DropdownMenuItem<String>(
                  value: code,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(code),
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value == null) return;
            _updateCountryCode(value);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: AppTextStyles.cairoFont14SecondaryMediumW500(
              color: AppColors.colorTextPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.v8),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomTextField(
                controller: widget.controller,
                hint: widget.hint,
                type: CustomTextFieldType.phone,
                validator: (value) {
                  return widget.validator?.call(
                    value,
                    _currentCode,
                  );
                },
                onChanged: _handlePhoneChanged,
                fillColor: widget.fillColor,
                borderRadius: widget.borderRadius,
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            _buildCodeBox(),
          ],
        ),
      ],
    );
  }
}
