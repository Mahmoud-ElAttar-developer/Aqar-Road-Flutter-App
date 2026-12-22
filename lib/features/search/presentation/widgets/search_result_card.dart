import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_state.dart';
import 'package:real_estate_app/features/property/presentation/views/property_details_view.dart';

class SearchResultCard extends StatelessWidget {
  final Map<String, dynamic> property;
  final VoidCallback? onTap;

  const SearchResultCard({super.key, required this.property, this.onTap});

  FavoritesCubit? _maybeFavoritesCubit(BuildContext context) {
    try {
      return context.watch<FavoritesCubit>();
    } catch (_) {
      return null;
    }
  }

  Future<void> _toggleFavorite(
    BuildContext context,
    FavoritesCubit? cubit,
    bool isFavorite,
    String propertyId,
  ) async {
    final isLoggedIn = getIt<AuthRepository>().isLoggedIn();
    if (!isLoggedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى تسجيل الدخول لإدارة المفضلة')),
      );
      return;
    }

    if (cubit == null || propertyId.isEmpty) return;

    if (isFavorite) {
      await cubit.removeFavorite(propertyId);
    } else {
      await cubit.addFavorite(propertyId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoritesCubit =
        _maybeFavoritesCubit(context) ?? getIt<FavoritesCubit>();
    final propertyId = property['id']?.toString() ?? '';

    return BlocBuilder<FavoritesCubit, FavoritesState>(
      bloc: favoritesCubit,
      builder: (context, state) {
        final isFavorite = state.isFavorite(propertyId);
        return _buildCard(context, favoritesCubit, isFavorite, propertyId);
      },
    );
  }

  Widget _buildCard(
    BuildContext context,
    FavoritesCubit? favoritesCubit,
    bool isFavorite,
    String propertyId,
  ) {
    final imageUrl = property['image']?.toString();

    return GestureDetector(
      onTap:
          onTap ??
          () {
            if (propertyId.isEmpty) return;
            final detailsView = PropertyDetailsView(propertyId: propertyId);
            final cubit = favoritesCubit ?? getIt<FavoritesCubit>()
              ..loadFavorites();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    BlocProvider.value(value: cubit, child: detailsView),
              ),
            );
          },

      child: Container(
        margin: EdgeInsets.only(bottom: AppSpacing.v16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.lightGrey),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(14.r),
                  ),
                  child: (imageUrl != null && imageUrl.isNotEmpty)
                      ? Image.network(
                          imageUrl,
                          height: 150.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _buildPlaceholderImage(),
                        )
                      : _buildPlaceholderImage(),
                ),
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: InkWell(
                    onTap: () => _toggleFavorite(
                      context,
                      favoritesCubit,
                      isFavorite,
                      propertyId,
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                    child: CircleAvatar(
                      radius: 16.r,
                      backgroundColor: Colors.white,
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 18.sp,
                        color: isFavorite
                            ? const Color(0xFFFF5120)
                            : AppColors.normalBlue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.s12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    property['title'] ?? 'كمبوند بادية',
                    style: AppTextStyles.cairoFont16BlueBoldW700(),
                  ),
                  SizedBox(height: AppSpacing.v4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        property['location'] ?? '6 أكتوبر، الجيزة',
                        style: AppTextStyles.cairoFont10SecondaryMediumW500(
                          fontSize: 11,
                        ),
                      ),
                      SizedBox(width: AppSpacing.s4),
                      Icon(
                        Icons.location_on_outlined,
                        size: 14.sp,
                        color: AppColors.colorTextSecondary,
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.v8),
                  Text(
                    '${property['price']} ج.م',
                    style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: AppSpacing.v8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildSpecItem(
                        Icons.square_foot,
                        '${property['area']} م²',
                      ),
                      SizedBox(width: AppSpacing.s12),
                      _buildSpecItem(
                        Icons.bed_outlined,
                        '${property['rooms']} غرف',
                      ),
                      SizedBox(width: AppSpacing.s12),
                      _buildSpecItem(
                        Icons.bathtub_outlined,
                        '${property['bathrooms']} حمام',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      height: 150.h,
      width: double.infinity,
      color: AppColors.lightBlue,
      child: Icon(Icons.apartment, size: 48.sp, color: AppColors.normalBlue),
    );
  }

  Widget _buildSpecItem(IconData icon, String text) {
    return Row(
      children: [
        Text(
          text,
          style: AppTextStyles.cairoFont10SecondaryMediumW500(fontSize: 11),
        ),
        SizedBox(width: 4.w),
        Icon(icon, size: 14.sp, color: AppColors.colorTextSecondary),
      ],
    );
  }
}
