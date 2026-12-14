import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/features/favorites/data/models/favorite_model.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_state.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class FeaturedSection extends StatelessWidget {
  const FeaturedSection({super.key});

  static const Color navyColor = Color(0xFF17243B);
  static const Color goldColor = Color(0xFFBDA75F);

  static const List<PropertyCardModel> testProperties = [
    PropertyCardModel(
      id: 'test_property_1',
      title: 'فيلا فاخرة',
      city: 'القاهرة',
      district: 'التجمع الخامس',
      price: 18500000,
      currency: 'جنيه',
      areaSqm: 320,
      bedrooms: 5,
      bathrooms: 4,
      imageUrl:
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
      isFavorite: false,
    ),
    PropertyCardModel(
      id: 'test_property_2',
      title: 'شقة مودرن',
      city: 'القاهرة',
      district: 'مدينة نصر',
      price: 3500000,
      currency: 'جنيه',
      areaSqm: 145,
      bedrooms: 3,
      bathrooms: 2,
      imageUrl:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
      isFavorite: false,
    ),
    PropertyCardModel(
      id: 'test_property_3',
      title: 'شقة بإطلالة مميزة',
      city: 'الجيزة',
      district: 'الشيخ زايد',
      price: 5200000,
      currency: 'جنيه',
      areaSqm: 180,
      bedrooms: 3,
      bathrooms: 2,
      imageUrl:
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
      isFavorite: false,
    ),
    PropertyCardModel(
      id: 'test_property_4',
      title: 'منزل عائلي',
      city: 'القاهرة',
      district: 'المعادي',
      price: 9200000,
      currency: 'جنيه',
      areaSqm: 260,
      bedrooms: 4,
      bathrooms: 3,
      imageUrl:
          'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=800',
      isFavorite: false,
    ),
    PropertyCardModel(
      id: 'test_property_5',
      title: 'شقة راقية',
      city: 'الإسكندرية',
      district: 'سموحة',
      price: 4100000,
      currency: 'جنيه',
      areaSqm: 155,
      bedrooms: 3,
      bathrooms: 2,
      imageUrl:
          'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800',
      isFavorite: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              Text(
                loc.featuredProperties,
                style: AppTextStyles.cairoFont16BlueBoldW700(),
              ),
              const Spacer(),
              Text(loc.viewAll, style: AppTextStyles.cairoFont16BlueBoldW700()),
              SizedBox(width: 6.w),
              Icon(Icons.arrow_back_ios_new, size: 19.sp, color: Colors.black),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 225.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            reverse: true,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: testProperties.length,
            separatorBuilder: (_, __) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              return PropertyCard(property: testProperties[index]);
            },
          ),
        ),
      ],
    );
  }
}

class PropertyCard extends StatelessWidget {
  final PropertyCardModel property;

  const PropertyCard({super.key, required this.property});

  FavoriteModel _toFavoriteModel() {
    return FavoriteModel(
      id: property.id,
      title: property.title,
      location: '${property.district}, ${property.city}',
      price: property.price,
      currency: property.currency,
      areaSqm: property.areaSqm,
      bedrooms: property.bedrooms,
      bathrooms: property.bathrooms,
      images: [property.imageUrl],
      isVerified: true,
      savedAt: DateTime.now(),
    );
  }

  Future<void> _toggleFavorite(BuildContext context, bool isFavorite) async {
    final cubit = context.read<FavoritesCubit>();

    if (isFavorite) {
      await cubit.removeFavorite(property.id);
    } else {
      await cubit.addFavorite(_toFavoriteModel());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isFavorite = state.favorites.any(
          (favorite) => favorite.id == property.id,
        );

        return GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Property details will be available in Sprint 3'),
              ),
            );
          },
          child: Container(
            width: 172.w,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.e2White,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.normalGold, width: 0.8.w),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 100.h,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        property.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return _buildImagePlaceholder();
                        },
                      ),

                      // Verified Icon
                      Positioned(
                        top: 7.h,
                        left: 7.w,
                        child: Icon(
                          Icons.verified,
                          color: Colors.green.shade700,
                          size: 21.sp,
                        ),
                      ),

                      // Favorite Icon
                      Positioned(
                        top: 7.h,
                        right: 7.w,
                        child: Material(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(8.r),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8.r),
                            onTap: () {
                              _toggleFavorite(context, isFavorite);
                            },
                            child: SizedBox(
                              width: 34.w,
                              height: 34.h,
                              child: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavorite
                                    ? const Color(0xFFC51C20)
                                    : Colors.grey,
                                size: 21.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(7.w, 6.h, 7.w, 8.h),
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
                            fontWeight: FontWeight.w900,
                            fontSize: 15.sp,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 15.sp,
                              color: FeaturedSection.goldColor,
                            ),
                            SizedBox(width: 2.w),
                            Expanded(
                              child: Text(
                                '${property.district}, ${property.city}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          '${property.price.toStringAsFixed(0)} ${property.currency}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: FeaturedSection.goldColor,
                            fontWeight: FontWeight.w900,
                            fontSize: 14.sp,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PropertyFeature(
                                icon: Icons.bathtub_outlined,
                                text: '${property.bathrooms} حمام',
                              ),
                              SizedBox(width: 5.w),
                              PropertyFeature(
                                icon: Icons.bed_outlined,
                                text: '${property.bedrooms} غرفة',
                              ),
                              SizedBox(width: 5.w),
                              PropertyFeature(
                                icon: Icons.square_foot,
                                text:
                                    '${property.areaSqm.toStringAsFixed(0)} م²',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
        Icon(icon, color: FeaturedSection.goldColor, size: 17.sp),
        SizedBox(width: 2.w),
        Text(
          text,
          style: TextStyle(color: FeaturedSection.navyColor, fontSize: 13.sp),
        ),
      ],
    );
  }
}
