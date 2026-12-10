import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/features/search/presentation/widgets/filter_bottom_sheet.dart';
import 'package:real_estate_app/features/search/presentation/widgets/search_result_card.dart';
import 'package:real_estate_app/features/search/presentation/widgets/sort_bottom_sheet.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _searchController = TextEditingController();
  String currentSort = 'الأحدث إضافة';
  Map<String, String?> activeFilters = {};

  final List<Map<String, dynamic>> allProperties = [
    {
      'title': 'كمبوند بادية - بالم هيلز',
      'location': '6 أكتوبر، الجيزة',
      'city': '6 أكتوبر',
      'price': '15,450,000',
      'numericPrice': 15450000,
      'area': 320,
      'rooms': 5,
      'baths': 3,
      'type': 'فيلا',
    },
    {
      'title': 'ماونتن فيو أي سيتي',
      'location': 'التجمع الخامس، القاهرة الجديدة',
      'city': 'القاهرة الجديدة',
      'price': '8,200,000',
      'numericPrice': 8200000,
      'area': 185,
      'rooms': 3,
      'baths': 2,
      'type': 'شقة',
    },
    {
      'title': 'سوديك إيست',
      'location': 'هليوبوليس الجديدة، القاهرة',
      'city': 'القاهرة الجديدة',
      'price': '11,900,000',
      'numericPrice': 11900000,
      'area': 240,
      'rooms': 4,
      'baths': 3,
      'type': 'دوبلكس',
    },
  ];

  List<Map<String, dynamic>> get filteredProperties {
    final query = _searchController.text.trim();
    var list = allProperties.where((item) {
      final matchesQuery = query.isEmpty ||
          item['title'].toString().contains(query) ||
          item['location'].toString().contains(query);
      final matchesType = activeFilters['propertyType'] == null ||
          item['type'] == activeFilters['propertyType'];
      final matchesCity = activeFilters['city'] == null ||
          activeFilters['city'] == 'كل المدن' ||
          item['city'] == activeFilters['city'];
      return matchesQuery && matchesType && matchesCity;
    }).toList();

    if (currentSort == 'السعر: من الأقل إلى الأعلى') {
      list.sort((a, b) => a['numericPrice'].compareTo(b['numericPrice']));
    } else if (currentSort == 'السعر: من الأعلى إلى الأقل') {
      list.sort((a, b) => b['numericPrice'].compareTo(a['numericPrice']));
    } else if (currentSort == 'المساحة: من الأكبر إلى الأصغر') {
      list.sort((a, b) => b['area'].compareTo(a['area']));
    }
    return list;
  }

  

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = filteredProperties;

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
                  onTap: _openFilterSheet,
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
                  onTap: _openSortSheet,
                  child: Container(
                    height: 46.h,
                    width: 46.w,
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(Icons.swap_vert, color: AppColors.normalBlue, size: 22.sp),
                  ),
                ),
                SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    textAlign: TextAlign.right,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'ابحث عن كمبوند أو مدينة...',
                      hintStyle: AppTextStyles.cairoFont10SecondaryMediumW500(fontSize: 12),
                      prefixIcon: Icon(Icons.search, color: AppColors.colorTextSecondary, size: 20.sp),
                      filled: true,
                      fillColor: AppColors.lightGrey.withValues(alpha: 0.6),
                      contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.s12),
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
                  currentSort,
                  style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
                ),
                Text(
                  'النتائج المتاحة (${results.length})',
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.v12),
            Expanded(
              child: results.isEmpty
                  ? CustomEmptyState(
                      icon: Icons.search_off_rounded,
                      title: 'لا توجد عقارات مطابقة',
                      description: 'جرب تغيير كلمات البحث أو إعادة ضبط الفلاتر لعرض خيارات أكثر.',
                      actionLabel: 'إعادة ضبط الفلاتر',
                      onAction: () {
                        setState(() {
                          _searchController.clear();
                          activeFilters.clear();
                        });
                      },
                    )
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        return SearchResultCard(property: results[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
  void _openFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FilterBottomSheet(
        onApplyFilters: (filters) {
          setState(() => activeFilters = filters);
        },
      ),
    );
  }

  void _openSortSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => SortBottomSheet(
        currentSort: currentSort,
        onSelectSort: (selected) {
          setState(() => currentSort = selected);
        },
      ),
    );
  }
}
