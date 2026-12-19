import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class FilterBottomSheet extends StatefulWidget {
  final Function(Map<String, String?> filters) onApplyFilters;
  final List<String>? availablePropertyTypes;
  final Map<String, String?>? initialFilters;

  const FilterBottomSheet({
    super.key,
    required this.onApplyFilters,
    this.availablePropertyTypes,
    this.initialFilters,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  String? selectedPropertyType;
  String? selectedBudget;
  String selectedCity = 'كل المدن';
  String selectedProjectStatus = 'الكل';
  String selectedDeveloper = 'كل المطورين';
  String selectedPriceRange = 'أي سعر';

  final List<String> defaultPropertyTypes = ['شقة', 'فيلا', 'دوبلكس', 'أرض'];
  final List<String> budgets = [
    'أقل من 5 مليون',
    '5 - 10 مليون',
    'أكثر من 10 مليون',
  ];
  final List<String> cities = [
    'كل المدن',
    'القاهرة الجديدة',
    'الشيخ زايد',
    'مدينة نصر',
    '6 أكتوبر',
  ];
  final List<String> projectStatuses = ['الكل', 'للبيع', 'للإيجار'];
  final List<String> developers = [
    'كل المطورين',
    'بالم هيلز',
    'إعمار',
    'سوديك',
  ];
  final List<String> priceRanges = [
    'أي سعر',
    '1M - 3M ج.م',
    '3M - 7M ج.م',
    'أكثر من 10 مليون',
  ];

  @override
  void initState() {
    super.initState();
    final init = widget.initialFilters;
    if (init != null) {
      selectedPropertyType = init['propertyType'];
      selectedBudget = init['budget'];
      selectedCity = init['city'] ?? 'كل المدن';
      selectedProjectStatus = init['status'] ?? 'الكل';
      selectedDeveloper = init['developer'] ?? 'كل المطورين';
      selectedPriceRange = init['priceRange'] ?? 'أي سعر';
    }
  }

  @override
  Widget build(BuildContext context) {
    final propertyTypesList =
        (widget.availablePropertyTypes != null &&
            widget.availablePropertyTypes!.isNotEmpty)
        ? widget.availablePropertyTypes!
        : defaultPropertyTypes;

    if (selectedPropertyType != null &&
        !propertyTypesList.contains(selectedPropertyType)) {
      selectedPropertyType = null;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s24,
        vertical: AppSpacing.v16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: AppSpacing.v16),
                decoration: BoxDecoration(
                  color: AppColors.darkGrey,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
            _buildTopDropdownField(
              hint: 'نوع العقار',
              icon: Icons.home_work_outlined,
              value: selectedPropertyType,
              items: propertyTypesList,
              onChanged: (val) => setState(() => selectedPropertyType = val),
            ),
            SizedBox(height: AppSpacing.v12),
            _buildTopDropdownField(
              hint: 'الميزانية',
              icon: Icons.payments_outlined,
              value: selectedBudget,
              items: budgets,
              onChanged: (val) => setState(() => selectedBudget = val),
            ),
            SizedBox(height: AppSpacing.v16),
            _buildLabeledDropdown(
              label: 'المدينة / المنطقة',
              value: selectedCity,
              items: cities,
              onChanged: (val) => setState(() => selectedCity = val!),
            ),
            SizedBox(height: AppSpacing.v12),
            _buildLabeledDropdown(
              label: 'حالة المشروع',
              value: selectedProjectStatus,
              items: projectStatuses,
              onChanged: (val) => setState(() => selectedProjectStatus = val!),
            ),

            SizedBox(height: AppSpacing.v12),
            _buildLabeledDropdown(
              label: 'نطاق السعر',
              value: selectedPriceRange,
              items: priceRanges,
              onChanged: (val) => setState(() => selectedPriceRange = val!),
            ),
            SizedBox(height: AppSpacing.v24),
            SizedBox(
              height: 48.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.normalGold,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  widget.onApplyFilters({
                    'propertyType': selectedPropertyType,
                    'budget': selectedBudget,
                    'city': selectedCity,
                    'status': selectedProjectStatus,
                    'developer': selectedDeveloper,
                    'priceRange': selectedPriceRange,
                  });
                  Navigator.pop(context);
                },
                child: Text(
                  'عرض النتائج',
                  style: AppTextStyles.cairoFont16WhiteBoldW700(),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.v12),
          ],
        ),
      ),
    );
  }

  Widget _buildTopDropdownField({
    required String hint,
    required IconData icon,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.lightGrey.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.darkGrey.withValues(alpha: 0.5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.colorTextSecondary,
          ),
          hint: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(hint, style: AppTextStyles.cairoFont14SecondaryMediumW500()),
              SizedBox(width: AppSpacing.s8),
              Icon(icon, size: 18.sp, color: AppColors.colorTextSecondary),
            ],
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                item,
                style: AppTextStyles.cairoFont14PrimaryRegularW400(),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildLabeledDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
        ),
        SizedBox(height: AppSpacing.v4),
        Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s12),
          decoration: BoxDecoration(
            color: AppColors.lightGrey.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: AppColors.darkGrey.withValues(alpha: 0.4),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.colorTextSecondary,
              ),
              items: items.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    item,
                    style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
