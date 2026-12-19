import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/features/search/presentation/view_models/search_cubit.dart';
import 'package:real_estate_app/features/search/presentation/widgets/filter_bottom_sheet.dart';
import 'package:real_estate_app/features/search/presentation/widgets/search_result_card.dart';
import 'package:real_estate_app/features/search/presentation/widgets/sort_bottom_sheet.dart';

class SearchView extends StatelessWidget {
  final bool openFilterOnStart;
  const SearchView({super.key, this.openFilterOnStart = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SearchCubit>()
        ..loadPropertyTypes()
        ..fetchProperties(),
      child: Builder(
        builder: (context) {
          if (openFilterOnStart) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _openFilterSheet(context);
            });
          }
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
                          child: Icon(
                            Icons.tune,
                            color: Colors.white,
                            size: 22.sp,
                          ),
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
                          onChanged: (value) {
                            context.read<SearchCubit>().updateSearchQuery(
                              value,
                            );
                          },
                          decoration: InputDecoration(
                            hintText: '...ابحث عن كمبوند أو مدينة',
                            hintStyle:
                                AppTextStyles.cairoFont10SecondaryMediumW500(
                                  fontSize: 12,
                                ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: AppColors.colorTextSecondary,
                              size: 20.sp,
                            ),
                            filled: true,
                            fillColor: AppColors.lightGrey.withValues(
                              alpha: 0.5,
                            ),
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
                  Expanded(
                    child: BlocBuilder<SearchCubit, SearchState>(
                      builder: (context, state) {
                        final cubit = context.read<SearchCubit>();
                        final properties = cubit.properties;
                        if (state is SearchLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (state is SearchError) {
                          return Center(child: Text(state.message));
                        }

                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  cubit.currentSort,
                                  style:
                                      AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
                                ),
                                Text(
                                  'النتائج المتاحة (${properties.length})',
                                  style:
                                      AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                                ),
                              ],
                            ),
                            SizedBox(height: AppSpacing.v12),
                            Expanded(
                              child: properties.isEmpty
                                  ? const CustomEmptyState(
                                      icon: Icons.search_off_rounded,
                                      title: 'لا يوجد عقارات مطابقة',
                                      description: 'جرب إعادة ضبط الفلاتر لعرض خيارات أكثر',
                                    )
                                  : ListView.builder(
                                      itemCount: properties.length,
                                      itemBuilder: (context, index) {
                                        return SearchResultCard(
                                          property: properties[index],
                                        );
                                      },
                                    ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openFilterSheet(BuildContext context) {
    final searchCubit = context.read<SearchCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FilterBottomSheet(
        availablePropertyTypes: searchCubit.propertyTypesList
            .map((e) => e['name']!)
            .toList(),
        initialFilters: searchCubit.activeFilters,
        onApplyFilters: (filters) {
          searchCubit.applyFilters(filters);
        },
      ),
    );
  }

  void _openSortSheet(BuildContext context) {
    final searchCubit = context.read<SearchCubit>();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => SortBottomSheet(
        currentSort: searchCubit.currentSort,
        onSelectSort: (selectedSort) {
          searchCubit.selectSort(selectedSort);
        },
      ),
    );
  }
}
