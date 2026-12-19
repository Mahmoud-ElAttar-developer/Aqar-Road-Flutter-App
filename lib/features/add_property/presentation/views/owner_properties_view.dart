import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';

import '../../data/repositories/owner_properties_repository.dart';
import '../view_models/owner_properties/owner_properties_cubit.dart';

class OwnerPropertiesView extends StatelessWidget {
  const OwnerPropertiesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OwnerPropertiesCubit(
        OwnerPropertiesRepository(getIt<DioClient>(), getIt<AuthRepository>()),
      )..loadProperties(),
      child: ColoredBox(
        color: AppColors.lightGold,
        child: SafeArea(
          child: BlocBuilder<OwnerPropertiesCubit, OwnerPropertiesState>(
            builder: (context, state) {
              final failure = state.failure;
              final hasStatus =
                  state.loading || failure != null || state.items.isEmpty;

              return ListView.builder(
                padding: EdgeInsets.all(AppSpacing.s16),
                itemCount: hasStatus ? 2 : state.items.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: AppSpacing.v16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'عقاراتي',
                            style:
                                AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                                  fontSize: 18,
                                  height: 34 / 18,
                                  color: AppColors.colorTextPrimary,
                                ),
                          ),
                          SizedBox(height: AppSpacing.v4),
                          Text(
                            'إدارة عقاراتك',
                            style: AppTextStyles.cairoFont14PrimaryRegularW400(
                              fontSize: 16,
                              height: 23 / 16,
                              color: const Color(0xff43474e),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (failure != null) {
                    final message = switch (failure.statusCode) {
                      401 => 'سجّل الدخول لعرض عقاراتك',
                      403 => 'ليس لديك صلاحية',
                      _ =>
                        failure.isConnectionError
                            ? 'لا يوجد اتصال بالإنترنت'
                            : 'حدث خطأ غير متوقع',
                    };

                    return Column(
                      children: [
                        Text(message, textAlign: TextAlign.center),
                        TextButton(
                          onPressed: context
                              .read<OwnerPropertiesCubit>()
                              .loadProperties,
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    );
                  }

                  if (state.items.isEmpty) {
                    return const Text(
                      'لا توجد عقارات',
                      textAlign: TextAlign.center,
                    );
                  }

                  final property = state.items[index - 1];

                  final badge = switch (property.purpose.trim().toLowerCase()) {
                    'sale' => 'للبيع',
                    'rent' => 'للإيجار',
                    'shared' => 'للمشاركة',
                    _ => '',
                  };

                  final currency = property.currency == 'EGP'
                      ? 'جنيه'
                      : property.currency;

                  final radius = BorderRadius.circular(12.r);

                  final missingImage = ColoredBox(
                    color: AppColors.lightGrey,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 30.sp,
                      color: AppColors.darkGrey,
                    ),
                  );

                  return Container(
                    margin: EdgeInsets.only(bottom: AppSpacing.v16),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: AppColors.lightGoldHover,
                      borderRadius: radius,
                    ),
                    foregroundDecoration: BoxDecoration(
                      borderRadius: radius,
                      border: Border.all(color: const Color(0xFFF0ECE4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AspectRatio(
                          aspectRatio: 358 / 159,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (property.imageUrl.isNotEmpty)
                                CachedNetworkImage(
                                  imageUrl: property.imageUrl,
                                  fit: BoxFit.contain,
                                  placeholder: (_, _) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  errorWidget: (_, _, _) => missingImage,
                                )
                              else
                                missingImage,
                              if (badge.isNotEmpty)
                                PositionedDirectional(
                                  top: 8.w,
                                  start: 7.w,
                                  child: Container(
                                    constraints: BoxConstraints(
                                      minWidth: 50.w,
                                      minHeight: 24.w,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12.w,
                                      vertical: 4.w,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0B8F1A),
                                      borderRadius: radius,
                                    ),
                                    child: Text(
                                      badge,
                                      textAlign: TextAlign.center,
                                      style:
                                          AppTextStyles.cairoFont16BlueBoldW700(
                                            fontSize: 12,
                                            height: 14 / 12,
                                            color: Colors.white,
                                          ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: 8.w,
                            end: 10.w,
                            bottom: 13.w,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                property.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style:
                                    AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                                      fontSize: 24,
                                      height: 45 / 24,
                                      color: const Color(0xFF050615),
                                    ),
                              ),
                              SizedBox(height: 4.w),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/location-1.svg',
                                    width: 24.w,
                                    height: 24.w,
                                  ),
                                  SizedBox(width: 4.w),
                                  Expanded(
                                    child: Text(
                                      property.locationLabel,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          AppTextStyles.cairoFont14PrimaryRegularW400(
                                            fontSize: 16,
                                            height: 23 / 16,
                                            color: const Color(0xFF43474E),
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4.w),
                              SizedBox(
                                width: 201.w,
                                child: Text(
                                  '${property.price} $currency',
                                  textAlign: TextAlign.center,
                                  style:
                                      AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                                        fontSize: 14,
                                        height: 26 / 14,
                                        color: AppColors.normalGold,
                                      ),
                                ),
                              ),
                              SizedBox(height: 14.w),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  _actionButton(
                                    label: 'تعديل',
                                    color: AppColors.lightGoldHover,
                                    background: AppColors.darkBlueHover,
                                    icon: SvgPicture.asset(
                                      'assets/icons/tabler_edit.svg',
                                      width: 24.w,
                                      height: 24.w,
                                      colorFilter: const ColorFilter.mode(
                                        AppColors.lightGoldHover,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    onPressed: () {
                                      // TODO: Implement editing soon.
                                    },
                                  ),
                                  SizedBox(width: 4.w),
                                  _actionButton(
                                    label: 'حذف',
                                    color: AppColors.errorNotification,
                                    background: Colors.transparent,
                                    icon: Icon(
                                      Icons.delete_outline_rounded,
                                      size: 22.w,
                                      color: AppColors.errorNotification,
                                    ),
                                    onPressed: () {
                                      // TODO: Implement deletion soon.
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _actionButton({
    required String label,
    required Color color,
    required Color background,
    required Widget icon,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        backgroundColor: background,
        minimumSize: Size(106.67.w, 39.w),
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
      ),
    );
  }
}
