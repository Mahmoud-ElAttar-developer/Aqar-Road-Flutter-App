import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_state.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/features/home/data/models/property_category_model.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_cubit.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_state.dart';
import 'package:real_estate_app/features/home/presentation/views/category_properties_view.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/core/widgets/custom_error_state.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import 'package:real_estate_app/features/property/presentation/views/property_details_view.dart';

class FeaturedSection extends StatelessWidget {
  const FeaturedSection({super.key});

  static const Color navyColor = Color(0xFF17243B);
  static const Color goldColor = Color(0xFFBDA75F);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final selectedCategory = state.selectedCategory;

        final sectionTitle =
            (selectedCategory == null || selectedCategory.isAll)
            ? loc.featuredProperties
            : selectedCategory.localizedLabel(
                isArabic: isArabic,
                allLabel: loc.allProperties,
              );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      sectionTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.cairoFont16BlueBoldW700(),
                    ),
                  ),
                  if (state.allProperties.isNotEmpty)
                    InkWell(
                      onTap: () => _openCategoryProperties(context),
                      borderRadius: BorderRadius.circular(8.r),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 2.h,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              loc.viewAll,
                              style: AppTextStyles.cairoFont16BlueBoldW700(
                                fontSize: 14,
                                color: AppColors.normalGold,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14.sp,
                              color: AppColors.normalGold,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            _buildBody(context, state, loc),
          ],
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    HomeState state,
    AppLocalizations loc,
  ) {
    if ((state.status == HomeStatus.initial ||
            state.status == HomeStatus.loading) &&
        state.allProperties.isEmpty) {
      return SizedBox(
        height: 180.h,
        child: const CustomLoadingIndicator(color: AppColors.normalGold),
      );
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

    final visibleCount = state.visiblePropertiesCount.clamp(
      0,
      state.filteredProperties.length,
    );

    final itemCount = visibleCount + (state.isLoadingMore ? 1 : 0);

    return SizedBox(
      height: 236.h,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification.metrics.axis == Axis.horizontal &&
              notification.metrics.extentAfter < 250) {
            context.read<HomeCubit>().loadMoreProperties();
          }

          return false;
        },

        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemCount: itemCount,
          separatorBuilder: (_, _) => SizedBox(width: 10.w),
          itemBuilder: (context, index) {
            if (index >= visibleCount) {
              return SizedBox(
                width: 60.w,
                child: const Center(
                  child: CircularProgressIndicator(color: AppColors.normalGold),
                ),
              );
            }

            return PropertyCard(property: state.filteredProperties[index]);
          },
        ),
      ),
    );
  }

  void _openCategoryProperties(BuildContext context) {
    final homeCubit = context.read<HomeCubit>();

    FavoritesCubit? favoritesCubit;

    try {
      favoritesCubit = context.read<FavoritesCubit>();
    } catch (_) {
      favoritesCubit = null;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) {
          final view = BlocProvider.value(
            value: homeCubit,
            child: const CategoryPropertiesView(),
          );

          if (favoritesCubit != null) {
            return BlocProvider.value(value: favoritesCubit, child: view);
          }

          return view;
        },
      ),
    );
  }
}

class PropertyCard extends StatelessWidget {
  final PropertyCardModel property;
  final double? width;
  final double? imageHeight;

  // Optional fields used by the Favorites screen.
  final DateTime? savedAt;
  final String? bedroomsLabel;
  final String? bathroomsLabel;

  const PropertyCard({
    super.key,
    required this.property,
    this.width,
    this.imageHeight,
    this.savedAt,
    this.bedroomsLabel,
    this.bathroomsLabel,
  });

  Future<void> _toggleFavorite(
    BuildContext context,
    FavoritesCubit? cubit,
    bool isFavorite,
  ) async {
    final isLoggedIn = getIt<AuthRepository>().isLoggedIn();

    if (!isLoggedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to manage your favorites')),
      );
      return;
    }

    if (cubit == null) return;

    if (isFavorite) {
      await cubit.removeFavorite(property.id);
    } else {
      await cubit.addFavorite(property.id);
    }
  }

  FavoritesCubit? _maybeFavoritesCubit(BuildContext context) {
    try {
      return context.watch<FavoritesCubit>();
    } catch (_) {
      return null;
    }
  }

  String _localizedPurpose(AppLocalizations loc) {
    switch (property.purpose.trim().toLowerCase()) {
      case 'rent':
        return loc.forRent;
      case 'sale':
      default:
        return loc.forSale;
    }
  }

  String _localizedType(bool isArabic) {
    return PropertyCategoryModel(
      id: property.propertyType.toLowerCase(),
      rawType: property.propertyType,
      count: 0,
    ).localizedLabel(isArabic: isArabic, allLabel: '');
  }

  String _formattedPrice(bool isArabic) {
    final formattedNumber = intl.NumberFormat(
      '#,##0',
      'en',
    ).format(property.price);

    final base = '$formattedNumber ${property.currency}';
    final period = property.rentPeriod?.trim();

    if (period != null && period.isNotEmpty) {
      final periodLabel = period.toLowerCase() == 'monthly'
          ? (isArabic ? 'شهرياً' : 'mo')
          : period;

      return '$base / $periodLabel';
    }

    return base;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final favoritesCubit = _maybeFavoritesCubit(context);

    if (favoritesCubit == null) {
      return _buildCard(
        context: context,
        loc: loc,
        isArabic: isArabic,
        favoritesCubit: null,
        isFavorite: property.isFavorited,
      );
    }

    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isFavorite = state.isFavorite(property.id);

        return _buildCard(
          context: context,
          loc: loc,
          isArabic: isArabic,
          favoritesCubit: favoritesCubit,
          isFavorite: isFavorite,
        );
      },
    );
  }

  Widget _buildCard({
    required BuildContext context,
    required AppLocalizations loc,
    required bool isArabic,
    required FavoritesCubit? favoritesCubit,
    required bool isFavorite,
  }) {
    final isRent = property.purpose.trim().toLowerCase() == 'rent';

    return GestureDetector(
      onTap: () {
        final detailsView = PropertyDetailsView(
          propertyId: property.id.toString(),
        );

        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) {
              if (favoritesCubit == null) {
                return detailsView;
              }

              return BlocProvider.value(
                value: favoritesCubit,
                child: detailsView,
              );
            },
          ),
        );
      },
      child: Container(
        width: width ?? 180.w,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.lightGold,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: AppColors.normalGold.withValues(alpha: 0.65),
            width: 0.9.w,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: imageHeight ?? 108.h,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (property.imageUrl.isNotEmpty)
                    Image.network(
                      property.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _buildImagePlaceholder(),
                    )
                  else
                    _buildImagePlaceholder(),

                  PositionedDirectional(
                    top: 8.h,
                    start: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: isRent
                            ? AppColors.darkBlueHover.withValues(alpha: 0.88)
                            : AppColors.normalGold.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        '${_localizedType(isArabic)} • ${_localizedPurpose(loc)}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  PositionedDirectional(
                    top: 7.h,
                    end: 7.w,
                    child: Material(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(8.r),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8.r),
                        onTap: () => _toggleFavorite(
                          context,
                          favoritesCubit,
                          isFavorite,
                        ),
                        child: SizedBox(
                          width: 32.w,
                          height: 32.h,
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite
                                ? const Color(0xFFC51C20)
                                : Colors.grey.shade600,
                            size: 19.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(9.w, 8.h, 9.w, 9.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: FeaturedSection.navyColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 14.sp,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14.sp,
                        color: FeaturedSection.goldColor,
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Text(
                          property.locationLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    _formattedPrice(isArabic),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.darkGoldHover,
                      fontWeight: FontWeight.w900,
                      fontSize: 13.sp,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 7.h),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PropertyFeature(
                          icon: Icons.bathtub_outlined,
                          text: bathroomsLabel ?? '${property.bathrooms}',
                        ),
                        SizedBox(width: 8.w),
                        PropertyFeature(
                          icon: Icons.bed_outlined,
                          text: bedroomsLabel ?? '${property.bedrooms}',
                        ),
                        SizedBox(width: 8.w),
                        PropertyFeature(
                          icon: Icons.square_foot,
                          text:
                              '${property.areaSqm.toStringAsFixed(0)} ${isArabic ? 'م²' : 'm²'}',
                        ),
                      ],
                    ),
                  ),
                  if (savedAt != null) ...[
                    SizedBox(height: 8.h),
                    Text(
                      '${isArabic ? 'تاريخ الإضافة للمفضلة' : 'Saved on'}: '
                      '${intl.DateFormat('dd/MM/yyyy').format(savedAt!)}',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: Colors.grey.shade200,
      child: Center(
        child: Icon(
          Icons.apartment_rounded,
          size: 36.sp,
          color: Colors.grey.shade400,
        ),
      ),
    );
  }
}

class PropertyFeature extends StatelessWidget {
  final IconData icon;
  final String text;

  const PropertyFeature({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: FeaturedSection.goldColor, size: 16.sp),
        SizedBox(width: 3.w),
        Text(
          text,
          style: TextStyle(
            color: FeaturedSection.navyColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
