import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/app_messenger.dart';
import 'package:real_estate_app/core/widgets/custom_dialogs.dart';
import 'package:real_estate_app/core/widgets/custom_error_state.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_model.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_model.dart';
import 'package:real_estate_app/features/appointments/data/models/property_media_model.dart';
import 'package:real_estate_app/features/appointments/presentation/utils/appointment_failure_messages.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_details_cubit.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_details_state.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_permissions.dart';
import 'package:real_estate_app/features/appointments/presentation/views/reschedule_appointment_view.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_actions_section.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_info_card.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_address_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_content_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_description_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_price_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_title_widget.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';
import 'package:real_estate_app/l10n/app_localizations_ar.dart';

class AppointmentDetailsView extends StatelessWidget {
  final AppointmentModel appointment;

  const AppointmentDetailsView({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<AppointmentDetailsCubit>(param1: appointment)..init(),
      child: _AppointmentDetailsBody(),
    );
  }
}

class _AppointmentDetailsBody extends StatelessWidget {
  _AppointmentDetailsBody();

  final AppLocalizationsAr l10n = AppLocalizationsAr();

  String _successMessage(AppLocalizations l10n, AppointmentAction? action) {
    switch (action) {
      case AppointmentAction.reschedule:
        return l10n.appointmentRescheduledMessage;
      case AppointmentAction.cancel:
        return l10n.appointmentCancelledMessage;
      default:
        return l10n.appointmentUpdatedMessage;
    }
  }

  Future<void> _handleAction(
    BuildContext context,
    AppointmentAction action,
  ) async {
    final cubit = context.read<AppointmentDetailsCubit>();
    final l10n = AppLocalizations.of(context)!;

    switch (action) {
      case AppointmentAction.reschedule:
        final DateTimeRange? range = await Navigator.of(context)
            .push<DateTimeRange>(
              MaterialPageRoute<DateTimeRange>(
                builder: (_) => RescheduleAppointmentView(
                  appointment: cubit.state.appointment,
                ),
              ),
            );

        if (range != null) {
          cubit.reschedule(startsAt: range.start, endsAt: range.end);
        }
        return;

      case AppointmentAction.cancel:
        final bool? confirmedCancel = await CustomDialogs.showConfirmation(
          context: context,
          title: l10n.cancelAppointmentQuestion,
          message: l10n.cancelAppointmentWarning,
          confirmLabel: l10n.cancelAppointment,
          cancelLabel: l10n.keepAppointment,
          confirmColor: AppColors.redColor,
        );
        if (confirmedCancel == true) cubit.perform(action);
        return;

      case AppointmentAction.reject:
        final bool? confirmedReject = await CustomDialogs.showConfirmation(
          context: context,
          title: l10n.rejectAppointmentQuestion,
          message: l10n.cancelAppointmentWarning,
          confirmLabel: l10n.rejectAppointment,
          cancelLabel: l10n.cancel,
          confirmColor: AppColors.redColor,
        );
        if (confirmedReject == true) cubit.perform(action);
        return;

      case AppointmentAction.noShow:
        final bool? confirmedNoShow = await CustomDialogs.showConfirmation(
          context: context,
          title: l10n.markNoShowQuestion,
          message: l10n.cancelAppointmentWarning,
          confirmLabel: l10n.markAppointmentNoShow,
          cancelLabel: l10n.cancel,
          confirmColor: AppColors.redColor,
        );
        if (confirmedNoShow == true) cubit.perform(action);
        return;

      case AppointmentAction.confirm:
      case AppointmentAction.complete:
        cubit.perform(action);
        return;
    }
  }

  List<Widget> _propertySection(AppointmentPropertyModel property) {
    return [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
        child: Text(
          l10n.associatedEstate,
          style: AppTextStyles.cairoFont14PrimaryRegularW400(),
        ),
      ),
      SizedBox(height: AppSpacing.v4),
      AppointmentPropertyImage(media: property.media),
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
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String languageCode = Localizations.localeOf(context).languageCode;

    return BlocListener<AppointmentDetailsCubit, AppointmentDetailsState>(
      listenWhen: (previous, current) =>
          previous.actionStatus != current.actionStatus &&
          (current.actionStatus == AppointmentActionStatus.success ||
              current.actionStatus == AppointmentActionStatus.failure),
      listener: (context, state) {
        if (state.actionStatus == AppointmentActionStatus.success) {
          AppMessenger.showSuccess(_successMessage(l10n, state.currentAction));
          return;
        }

        CustomDialogs.showError(
          context: context,
          title: l10n.actionFailed,
          message:
              state.actionFailure?.appointmentMessage(l10n) ??
              l10n.unknownError,
          buttonLabel: l10n.ok,
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xffF8F6F0),
        appBar: CustomAppBar(
          title: l10n.appointmentDetails,
          showBackButton: true,
        ),
        body: SafeArea(
          child: BlocBuilder<AppointmentDetailsCubit, AppointmentDetailsState>(
            builder: (context, state) {
              final appointment = state.appointment;
              final actions = state.availableActions;
              final property = state.property;

              return ListView(
                children: [
                  SizedBox(height: AppSpacing.v16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                    child: AppointmentCard(
                      title: appointment.propertyTitle,
                      date: appointment.scheduledAtUtc,
                      status: appointment.status,
                    ),
                  ),
                  SizedBox(height: AppSpacing.v16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                    child: AppointmentInfoCard(
                      appointment: appointment,
                      languageCode: languageCode,
                    ),
                  ),

                  // Buttons
                  if (actions.isNotEmpty) ...[
                    SizedBox(height: AppSpacing.v24),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                      child: AppointmentActionsSection(
                        actions: actions,
                        isBusy: state.isSubmitting,
                        runningAction: state.isSubmitting
                            ? state.currentAction
                            : null,
                        onAction: (action) => _handleAction(context, action),
                      ),
                    ),
                  ],
                  SizedBox(height: AppSpacing.v32),

                  // Related property
                  if (state.propertyStatus == PropertyLoadStatus.loading)
                    SizedBox(
                      height: 80.h,
                      child: const CustomLoadingIndicator(
                        color: AppColors.normalGold,
                      ),
                    ),
                  if (state.propertyStatus == PropertyLoadStatus.failure ||
                      (state.propertyStatus == PropertyLoadStatus.loaded &&
                          property == null))
                    CustomErrorState(
                      title: l10n.associatedEstate,
                      message: state.propertyErrorMessage ?? l10n.unknownError,
                      retryLabel: l10n.retry,
                      onRetry: () => context
                          .read<AppointmentDetailsCubit>()
                          .loadProperty(),
                      iconColor: AppColors.normalGold,
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                    ),
                  if (state.propertyStatus == PropertyLoadStatus.loaded &&
                      property != null)
                    ..._propertySection(property),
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

class AppointmentPropertyImage extends StatelessWidget {
  const AppointmentPropertyImage({super.key, required this.media});

  final List<PropertyMediaModel> media;

  Widget _placeholder() {
    return Container(
      width: double.infinity,
      height: 200.h,
      alignment: Alignment.center,
      color: Colors.grey,
      child: Icon(Icons.broken_image, size: 24.sp),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = media.where((item) {
      final type = item.type.trim().toLowerCase();
      final contentType = item.contentType.trim().toLowerCase();
      return item.url.trim().isNotEmpty &&
          !type.contains('video') &&
          !contentType.contains('video');
    }).toList()..sort((a, b) {
      if (a.isPrimary != b.isPrimary) return a.isPrimary ? -1 : 1;
      return a.sortOrder.compareTo(b.sortOrder);
    });

    if (images.isEmpty) return _placeholder();

    return Image.network(
      images.first.url.trim(),
      width: double.infinity,
      height: 200.h,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => _placeholder(),
    );
  }
}
