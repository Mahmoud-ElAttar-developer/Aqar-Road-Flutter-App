import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_error_state.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/property/presentation/view_models/property_details_cubit.dart';
import 'package:real_estate_app/features/property/presentation/view_models/property_details_state.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PropertyDetailsView extends StatefulWidget {
  final String propertyId;

  const PropertyDetailsView({super.key, required this.propertyId});

  @override
  State<PropertyDetailsView> createState() => _PropertyDetailsViewState();
}

class _PropertyDetailsViewState extends State<PropertyDetailsView> {
  late final PropertyDetailsCubit _cubit = getIt<PropertyDetailsCubit>()
    ..loadProperty(widget.propertyId);
  bool? _favoriteOverride;
  int _currentImage = 0;

  static const List<String> _months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    const appBar = CustomAppBar(
      title: 'تفاصيل العقار',
      showBackButton: true,
      showShare: true,
    );

    return BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
      bloc: _cubit,
      builder: (context, state) {
        final property = state.property;

        if (state.status == PropertyDetailsStatus.loading) {
          return const Scaffold(
            backgroundColor: AppColors.lightGold,
            appBar: appBar,
            body: CustomLoadingIndicator(color: AppColors.normalGold),
          );
        }

        if (state.status == PropertyDetailsStatus.failure || property == null) {
          return Scaffold(
            backgroundColor: AppColors.lightGold,
            appBar: appBar,
            body: CustomErrorState(
              message: state.errorMessage ?? loc.unknownError,
              retryLabel: loc.retry,
              onRetry: () => _cubit.loadProperty(widget.propertyId),
            ),
          );
        }

        final isFavorite = _favoriteOverride ?? property.isFavorited;
        final price = property.price
            .toStringAsFixed(0)
            .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.');
        final currency = property.currency == 'EGP' ? 'ج.م' : property.currency;
        final periodLabel = switch (property.rentPeriod?.toLowerCase()) {
          'daily' => 'يومياً',
          'monthly' => 'شهرياً',
          'yearly' => 'سنوياً',
          _ => property.rentPeriod,
        };
        final features = [
          (
            Icons.bed_outlined,
            property.bedrooms?.toString() ?? '—',
            'غرفة نوم',
          ),
          (
            Icons.bathtub_outlined,
            property.bathrooms?.toString() ?? '—',
            'حمام',
          ),
          (
            Icons.directions_car_outlined,
            property.garages?.toString() ?? '—',
            'جراج',
          ),
          (Icons.square_foot, property.areaSize.toStringAsFixed(0), 'المساحة'),
        ];
        final memberSince = property.ownerMemberSince;

        return Scaffold(
          backgroundColor: AppColors.lightGold,
          appBar: appBar,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Images slider
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    if (property.images.isNotEmpty)
                      CarouselSlider.builder(
                        itemCount: property.images.length,
                        itemBuilder: (context, index, realIndex) {
                          return CachedNetworkImage(
                            imageUrl: property.images[index],
                            width: double.infinity,
                            height: 260.h,
                            fit: BoxFit.cover,
                            placeholder: (_, _) =>
                                Container(color: AppColors.lightGoldActive),
                            errorWidget: (_, _, _) => Container(
                              color: AppColors.lightGoldActive,
                              child: const Icon(
                                Icons.home_outlined,
                                size: 60,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                        options: CarouselOptions(
                          height: 260.h,
                          viewportFraction: 1,
                          enableInfiniteScroll: property.images.length > 1,
                          onPageChanged: (index, reason) {
                            setState(() => _currentImage = index);
                          },
                        ),
                      )
                    else
                      Container(
                        width: double.infinity,
                        height: 260.h,
                        color: AppColors.lightGoldActive,
                        child: const Icon(
                          Icons.home_outlined,
                          size: 60,
                          color: Colors.grey,
                        ),
                      ),
                    if (property.images.length > 1)
                      Positioned(
                        bottom: 12.h,
                        child: AnimatedSmoothIndicator(
                          activeIndex: _currentImage,
                          count: property.images.length,
                          effect: ExpandingDotsEffect(
                            dotWidth: 8.w,
                            dotHeight: 8.h,
                            spacing: 5.w,
                            activeDotColor: AppColors.normalGold,
                            dotColor: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.all(AppSpacing.s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title + rating
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              property.title,
                              style: AppTextStyles.cairoFont16BlueBoldW700(),
                            ),
                          ),
                          Icon(
                            Icons.star,
                            color: AppColors.normalGold,
                            size: 18.sp,
                          ),
                          SizedBox(width: AppSpacing.s4),
                          Text(
                            '(${property.rating?.toStringAsFixed(1) ?? '—'})',
                            style:
                                AppTextStyles.cairoFont10SecondaryMediumW500(),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.v8),
                      // Price
                      Text(
                        '$price $currency${periodLabel == null ? '' : ' / $periodLabel'}',
                        style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                      ),
                      SizedBox(height: AppSpacing.v16),
                      // Description
                      Text(
                        'وصف العقار',
                        style: AppTextStyles.cairoFont16BlueBoldW700(),
                      ),
                      SizedBox(height: AppSpacing.v8),
                      Text(
                        property.description,
                        style: AppTextStyles.cairoFont14SecondaryMediumW500(),
                      ),
                      SizedBox(height: AppSpacing.v16),
                      // Features
                      Row(
                        children: features.map((f) {
                          return Expanded(
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: AppSpacing.s4,
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: AppSpacing.v12,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.lightGoldHover,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: AppColors.lightGoldActive,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    f.$1,
                                    color: AppColors.darkBlue,
                                    size: 26.sp,
                                  ),
                                  SizedBox(height: AppSpacing.v4),
                                  Text(
                                    f.$2,
                                    style:
                                        AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                                  ),
                                  Text(
                                    f.$3,
                                    style:
                                        AppTextStyles.cairoFont10SecondaryMediumW500(),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: AppSpacing.v16),
                      // Location
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: AppColors.colorTextSecondary,
                            size: 20.sp,
                          ),
                          SizedBox(width: AppSpacing.s8),
                          Expanded(
                            child: Text(
                              property.address,
                              style:
                                  AppTextStyles.cairoFont14SecondaryMediumW500(),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.v4),
                      GestureDetector(
                        // TODO: open the map using property.latitude / longitude
                        onTap: () {},
                        child: Text(
                          'عرض على الخريطة',
                          style:
                              AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                        ),
                      ),
                      SizedBox(height: AppSpacing.v16),
                      // Owner card
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(AppSpacing.s12),
                        decoration: BoxDecoration(
                          color: AppColors.lightGoldHover,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.normalGold),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: property.ownerAvatarUrl != null
                                      ? CachedNetworkImage(
                                          imageUrl: property.ownerAvatarUrl!,
                                          width: 72.w,
                                          height: 72.h,
                                          fit: BoxFit.cover,
                                          errorWidget: (_, _, _) => Container(
                                            width: 72.w,
                                            height: 72.h,
                                            color: AppColors.lightGoldActive,
                                            child: const Icon(Icons.person),
                                          ),
                                        )
                                      : Container(
                                          width: 72.w,
                                          height: 72.h,
                                          color: AppColors.lightGoldActive,
                                          child: const Icon(Icons.person),
                                        ),
                                ),
                                SizedBox(width: AppSpacing.s12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        property.ownerName ?? '—',
                                        style:
                                            AppTextStyles.cairoFont16BlueBoldW700(),
                                      ),
                                      Text(
                                        property.ownerRole ?? 'مالك العقار',
                                        style:
                                            AppTextStyles.cairoFont14SecondaryMediumW500(),
                                      ),
                                      if (memberSince != null)
                                        Text(
                                          'عضو منذ ${_months[memberSince.month - 1]} ${memberSince.year}',
                                          style:
                                              AppTextStyles.cairoFont10SecondaryMediumW500(),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: AppSpacing.v12),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomPrimaryButton(
                                    text: 'اتصال',
                                    // TODO: call property.ownerPhone (url_launcher)
                                    onPressed: () {},
                                    backgroundColor: Colors.transparent,
                                    textColor: AppColors.darkBlue,
                                    borderColor: AppColors.darkGrey,
                                    size: CustomButtonSize.small,
                                    icon: Icons.phone_outlined,
                                  ),
                                ),
                                SizedBox(width: AppSpacing.s8),
                                Expanded(
                                  child: CustomPrimaryButton(
                                    text: 'دردشة',
                                    // TODO: open chat with the owner
                                    onPressed: () {},
                                    backgroundColor: Colors.transparent,
                                    textColor: AppColors.darkBlue,
                                    borderColor: AppColors.darkGrey,
                                    size: CustomButtonSize.small,
                                    icon: Icons.chat_bubble_outline,
                                  ),
                                ),
                                SizedBox(width: AppSpacing.s8),
                                Expanded(
                                  child: CustomPrimaryButton(
                                    text: 'واتساب',
                                    // TODO: open WhatsApp (url_launcher)
                                    onPressed: () {},
                                    backgroundColor: Colors.transparent,
                                    textColor: AppColors.darkBlue,
                                    borderColor: AppColors.darkGrey,
                                    size: CustomButtonSize.small,
                                    icon: Icons.message_outlined,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.s16,
                AppSpacing.v8,
                AppSpacing.s16,
                AppSpacing.v12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CustomPrimaryButton(
                      text: 'حجز موعد للمعاينة',
                      // TODO: open the appointment booking screen
                      onPressed: () {},
                      backgroundColor: AppColors.normalGold,
                      textColor: Colors.white,
                      icon: Icons.calendar_today_outlined,
                      height: 48.h,
                      borderRadius: 12.r,
                    ),
                  ),
                  SizedBox(width: AppSpacing.s12),
                  Material(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(12.r),
                    child: InkWell(
                      onTap: () =>
                          setState(() => _favoriteOverride = !isFavorite),
                      borderRadius: BorderRadius.circular(12.r),
                      child: SizedBox(
                        width: 48.w,
                        height: 48.h,
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite
                              ? AppColors.redColor
                              : AppColors.darkBlue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
