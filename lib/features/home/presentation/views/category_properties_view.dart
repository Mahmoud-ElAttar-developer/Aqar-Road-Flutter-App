import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/core/widgets/custom_error_state.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_cubit.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_state.dart';
import 'package:real_estate_app/features/home/presentation/widgets/categories_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/featured_section.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

/// Displays all properties filtered by the selected home category.
class CategoryPropertiesView extends StatelessWidget {
  const CategoryPropertiesView({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final selectedCategory = state.selectedCategory;
        final title = (selectedCategory == null || selectedCategory.isAll)
            ? loc.allProperties
            : selectedCategory.localizedLabel(
                isArabic: isArabic,
                allLabel: loc.allProperties,
              );

        return Scaffold(
          backgroundColor: AppColors.splashBG,
          appBar: CustomAppBar(showBackButton: true, title: title),
          body: Column(
            children: [
              CategoriesSection(
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              Expanded(
                child: RefreshIndicator(
                  color: AppColors.normalGold,
                  onRefresh: () =>
                      context.read<HomeCubit>().loadProperties(refresh: true),
                  child: _buildList(context, state, loc),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildList(
    BuildContext context,
    HomeState state,
    AppLocalizations loc,
  ) {
    if (state.isLoading && state.allProperties.isEmpty) {
      return const CustomLoadingIndicator(color: AppColors.normalGold);
    }

    if (state.status == HomeStatus.failure && state.allProperties.isEmpty) {
      return CustomErrorState(
        message: state.errorMessage ?? loc.unknownError,
        retryLabel: loc.retry,
        onRetry: () => context.read<HomeCubit>().loadProperties(),
      );
    }

    if (state.filteredProperties.isEmpty) {
      return CustomEmptyState(
        icon: Icons.home_work_outlined,
        iconColor: AppColors.normalGold,
        title: loc.noData,
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 20.h),
      itemCount: state.filteredProperties.length,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        return PropertyCard(
          property: state.filteredProperties[index],
          width: double.infinity,
          imageHeight: 165.h,
        );
      },
    );
  }
}
