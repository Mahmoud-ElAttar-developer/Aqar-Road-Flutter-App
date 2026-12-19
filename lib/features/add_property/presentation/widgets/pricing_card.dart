import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_state.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';

class PricingCard extends StatelessWidget {
  const PricingCard({
    super.key,
    required this.priceController,
    required this.onPriceChanged,
    required this.priceValidator,
  });

  final TextEditingController priceController;
  final ValueChanged<String> onPriceChanged;
  final FormFieldValidator<String> priceValidator;

  static final CurrencyTextInputFormatter _priceFormatter =
      CurrencyTextInputFormatter.currency(
        locale: 'en',
        symbol: '',
        decimalDigits: 0,
        enableNegative: false,
        maintainCursorPosition: true,
      );

  static final _invalidCharacter = RegExp(r'[^0-9,]');
  static final _priceInput = TextInputFormatter.withFunction((
    oldValue,
    newValue,
  ) {
    final text = newValue.text;
    if (_invalidCharacter.hasMatch(text)) return oldValue;

    // Keep the 15-character input limit without truncating a paste.
    // Grouping may have made the previous display longer, so allow deletion.
    if (text.length > 15 &&
        text.replaceAll(',', '').length >=
            oldValue.text.replaceAll(',', '').length) {
      return oldValue;
    }

    // Only existing commas may be temporarily out of place during editing.
    if (text.contains(',') &&
        PropertyPricingCubit.parsePriceText(text) == null) {
      final cursor = newValue.selection.end;
      final selection = oldValue.selection;
      if (cursor < 0 || !selection.isValid) return oldValue;
      final left = text.substring(0, cursor);
      final prefix = left.substring(0, left.lastIndexOf(',') + 1);
      if (!selection.textBefore(oldValue.text).startsWith(prefix) ||
          !selection
              .textAfter(oldValue.text)
              .endsWith(text.substring(cursor))) {
        return oldValue;
      }
    }
    return _priceFormatter.formatEditUpdate(oldValue, newValue);
  });

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyPricingCubit>();
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: AppColors.lightGoldActive.withValues(alpha: 0.7),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomFieldLabel(
                    label: 'السعر الإجمالي المطلوب',
                    trailing: Text(
                      '*',
                      style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                        fontSize: 14,
                        color: AppColors.redColor,
                      ),
                    ),
                  ),
                  Text(
                    'جنيه مصري',
                    style: AppTextStyles.cairoFont14SecondaryMediumW500(
                      fontSize: 12,
                      color: AppColors.normalBlue,
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSpacing.v12),

              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [_priceInput],
                onChanged: onPriceChanged,
                validator: priceValidator,
                style: AppTextStyles.cairoFont16BlueBoldW700(
                  fontSize: 20,
                  height: 1.3,
                  color: AppColors.colorTextPrimary,
                ),
                decoration: InputDecoration(
                  hintText: '0',
                  hintStyle: AppTextStyles.cairoFont14SecondaryMediumW500(
                    fontSize: 16,
                    color: AppColors.colorTextSecondary,
                  ),
                  errorStyle: AppTextStyles.cairoFont10SecondaryMediumW500(
                    color: AppColors.redColor,
                    fontSize: 12,
                    height: 1.4,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.s16,
                    vertical: 14.h,
                  ),
                  suffixIcon: Container(
                    margin: EdgeInsetsDirectional.only(end: AppSpacing.s12),
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightGoldHover,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'ج.م',
                      style: AppTextStyles.cairoFont14SecondaryMediumW500(
                        fontSize: 13,
                        height: 1.2,
                        color: AppColors.colorTextSecondary,
                      ),
                    ),
                  ),
                  suffixIconConstraints: const BoxConstraints(),
                  border: _border(AppColors.darkGrey),
                  enabledBorder: _border(AppColors.darkGrey),
                  focusedBorder: _border(AppColors.normalGold),
                  errorBorder: _border(AppColors.redColor),
                  focusedErrorBorder: _border(AppColors.redColor),
                ),
              ),

              BlocBuilder<PropertyPricingCubit, PropertyPricingState>(
                buildWhen: (previous, current) =>
                    previous.price != current.price,
                builder: (context, state) {
                  final priceWords = state.priceInWords;

                  if (priceWords == null) {
                    return const SizedBox.shrink();
                  }

                  return Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(top: AppSpacing.v12),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.s12,
                      vertical: AppSpacing.v8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightGoldHover,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.eco_outlined,
                          size: 16.r,
                          color: AppColors.confirmedAppointmentStatus,
                        ),
                        SizedBox(width: AppSpacing.s8),
                        Expanded(
                          child: Text(
                            priceWords,
                            style: AppTextStyles.cairoFont10SecondaryMediumW500(
                              fontSize: 11,
                              height: 1.4,
                              color: AppColors.colorTextSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: AppSpacing.v16),
              const Divider(color: AppColors.lightGrey, height: 1),
              SizedBox(height: AppSpacing.v8),

              BlocBuilder<PropertyPricingCubit, PropertyPricingState>(
                buildWhen: (previous, current) =>
                    previous.isNegotiable != current.isNegotiable ||
                    previous.includesMaintenanceAndGarage !=
                        current.includesMaintenanceAndGarage,
                builder: (context, state) {
                  return Column(
                    children: [
                      _buildToggle(
                        icon: Icons.handshake_outlined,
                        label: 'قابل للتفاوض البسيط عند الجدية',
                        value: state.isNegotiable,
                        onChanged: cubit.setNegotiable,
                      ),
                      _buildToggle(
                        icon: Icons.verified_user_outlined,
                        label: 'السعر شامل وديعة الصيانة ورسوم الجراج',
                        value: state.includesMaintenanceAndGarage,
                        onChanged: cubit.setIncludesMaintenanceAndGarage,
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggle({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      contentPadding: EdgeInsets.zero,
      dense: true,
      visualDensity: VisualDensity.compact,
      secondary: Icon(icon, size: 18.r, color: AppColors.normalGold),
      title: Text(
        label,
        style: AppTextStyles.cairoFont14SecondaryMediumW500(
          fontSize: 13,
          height: 1.4,
          color: AppColors.colorTextPrimary,
        ),
      ),
      activeThumbColor: Colors.white,
      activeTrackColor: AppColors.normalGold,
      inactiveThumbColor: Colors.white,
      inactiveTrackColor: AppColors.lightGrey,
      trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
    );
  }
}
