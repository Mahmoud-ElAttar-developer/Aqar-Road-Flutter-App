import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/features/search/presentation/widgets/filter_bottom_sheet.dart';
import 'package:real_estate_app/features/search/presentation/widgets/search_result_card.dart';
import 'package:real_estate_app/features/search/presentation/widgets/sort_bottom_sheet.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  static const List<Map<String, dynamic>> _dummyProperties = [
    {
      'title': 'كمبوند بادية - بالم هيلز',
      'location': '6 أكتوبر، الجيزة',
      'price': '15,450,000',
      'area': 320,
      'rooms': 5,
      'baths': 3,
    },
    {
      'title': 'ماونتن فيو أي سيتي',
      'location': 'التجمع الخامس، القاهرة الجديدة',
      'price': '8,200,000',
      'area': 185,
      'rooms': 3,
      'baths': 2,
    },
    {
      'title': 'سوديك إيست',
      'location': 'هليوبوليس الجديدة، القاهرة',
      'price': '11,900,000',
      'area': 240,
      'rooms': 4,
      'baths': 3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'البحث والنتائج',
          style: AppTextStyles.cairoFont16BlueBoldW700(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => _openFilterSheet(context),
                  child: Container(
                    height: 46.h,
                    width: 46.w,
                    decoration: BoxDecoration(
                      color: AppColors.normalGold,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(Icons.tune, color: Colors.white, size: 22.sp),
                  ),
                ),
                SizedBox(width: AppSpacing.s8),
                GestureDetector(
                  onTap: () => _openSortSheet(context),
                  child: Container(
                    height: 46.h,
                    width: 46.w,
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      Icons.swap_vert,
                      color: AppColors.normalBlue,
                      size: 22.sp,
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: 'ابحث عن كمبوند أو مدينة...',
                      hintStyle: AppTextStyles.cairoFont10SecondaryMediumW500(
                        fontSize: 12,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.colorTextSecondary,
                        size: 20.sp,
                      ),
                      filled: true,
                      fillColor: AppColors.lightGrey.withValues(alpha: 0.6),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.s12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.v12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الأحدث إضافة',
                  style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
                ),
                Text(
                  'النتائج المتاحة (${_dummyProperties.length})',
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.v12),
            Expanded(
              child: _dummyProperties.isEmpty
                  ? const CustomEmptyState(
                      icon: Icons.search_off_rounded,
                      title: 'لا توجد عقارات مطابقة',
                      description: 'جرب تغيير كلمات البحث أو إعادة ضبط الفلاتر لعرض خيارات أكثر.',
                    )
                  : ListView.builder(
                      itemCount: _dummyProperties.length,
                      itemBuilder: (context, index) {
                        return SearchResultCard(
                          property: _dummyProperties[index],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _openFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FilterBottomSheet(onApplyFilters: (_) {}),
    );
  }

  void _openSortSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) =>
          SortBottomSheet(currentSort: 'الأحدث إضافة', onSelectSort: (_) {}),
    );
  }
}
