import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_cubit.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_state.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_address_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_content_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_description_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_price_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_title_widget.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';

class AppointmentDetailsView extends StatelessWidget {
  final AppointmentModel appointment;

  const new({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<AppointmentCubit>()..getAppoProp(appointment.propertyId),
      child: Scaffold(
        backgroundColor: const Color(0xffF8F6F0),
        appBar: CustomAppBar(title: 'تفاصيل الموعد', showBackButton: true),
        body: SafeArea(
          child: BlocBuilder<AppointmentCubit, AppointmentState>(
            builder: (context, state) {
              if (state.status == AppointmentFetchStatus.loading) {
                return CustomLoadingIndicator();
              }

              if (state.status == AppointmentFetchStatus.failure) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.errorMessage ?? 'حدث خطأ'),
                      SizedBox(height: 12.h),
                      ElevatedButton(
                        onPressed: () {
                          context.read<AppointmentCubit>().getAppoProp(
                            appointment.propertyId,
                          );
                        },
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                );
              }

              final property = state.property!;

              final imageUrl = property.media.isNotEmpty
                  ? property.media.first.url
                  : null;

              return ListView(
                children: [
                  SizedBox(height: AppSpacing.v16),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: AppSpacing.s16,
                    ),
                    child: AppointmentCard(
                      title: appointment.propertyTitle,
                      date: appointment.scheduledAtUtc,
                      status: appointment.status,
                    ),
                  ),
                  SizedBox(height: AppSpacing.v32),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: AppSpacing.s16,
                    ),
                    child: Text(
                      'العقار المرتبط',
                      style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                    ),
                  ),
                  SizedBox(height: AppSpacing.v4),
                  imageUrl == null
                      ? Container(
                          width: double.infinity,
                          height: 200.h,
                          alignment: Alignment.center,
                          color: Colors.grey,
                          child: Icon(Icons.broken_image, size: 24.sp),
                        )
                      : Image.network(
                          imageUrl,
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.cover,
                        ),
                  SizedBox(height: AppSpacing.v32),
                  PropertyTitleWidget(title: property.title),
                  SizedBox(height: AppSpacing.v16),
                  PropertyPriceWidget(price: property.pricing.price),
                  SizedBox(height: AppSpacing.v32),
                  ProertyDescriptionWidget(description: property.description),
                  SizedBox(height: AppSpacing.v16),
                  PropertyContentWidget(
                    bedroomCount: property.bedroomsCount,
                    bathroomCount: property.bathroomsCount,
                    area: property.areaSize,
                  ),
                  SizedBox(height: AppSpacing.v16),
                  PropertyLocationWidget(address: property.location.address),
                  SizedBox(height: AppSpacing.v32),
                  SizedBox(height: AppSpacing.v32),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
