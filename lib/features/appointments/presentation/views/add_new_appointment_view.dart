import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/validators/localized_validators.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/data/models/appointment_property_list_model.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_cubit.dart';
import 'package:real_estate_app/features/appointments/presentation/view_models/appointment_state.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/additional_notes_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_type_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/calendar_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_selection_bottom_sheet.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_selector_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/time_selection_widget.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class AddNewAppointmentView extends StatefulWidget {
  const new({super.key});

  @override
  State<AddNewAppointmentView> createState() => _AddNewAppointmentViewState();
}

class _AddNewAppointmentViewState extends State<AddNewAppointmentView> {
  AppointmentPropertyListModel? selectedProperty;
  String appointmentType = 'InPerson';
  DateTime? selectedDate;
  TimeOfDay selectedTime = const TimeOfDay(hour: 9, minute: 0);
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController message = TextEditingController();
  TextEditingController notes = TextEditingController();

  DateTime getScheduledDateTime() {
    final date = selectedDate!;

    final scheduledDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    return scheduledDateTime.toUtc();
  }

  DateTime getEndsAtDateTime() {
    return getScheduledDateTime().add(const Duration(hours: 1));
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    message.dispose();
    notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AppointmentCubit>()..getProperties(),
      child: Scaffold(
        backgroundColor: Color(0xffF8F6F0),
        appBar: CustomAppBar(title: 'إضافة موعد جديد', showBackButton: true),
        body: SafeArea(
          child: Container(
            padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
            child: BlocBuilder<AppointmentCubit, AppointmentState>(
              builder: (context, state) {
                if (state.status == AppointmentFetchStatus.loading) {
                  return const CustomLoadingIndicator();
                }

                if (state.status == AppointmentFetchStatus.failure) {
                  return Center(child: Text(state.errorMessage ?? 'حدث خطأ'));
                }

                final validators = LocalizedValidators(
                  AppLocalizations.of(context)!,
                );
                final properties = state.properties
                    .where((property) => property.status == 'Available')
                    .toList();
                return ListView(
                  children: [
                    SizedBox(height: AppSpacing.v16),
                    Text(
                      'العقار المرتبط',
                      style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                    ),
                    SizedBox(height: AppSpacing.s4),
                    PropertySelectorWidget(
                      title: selectedProperty?.title,
                      imageUrl: selectedProperty?.primaryImage,
                      onTap: () async {
                        final property =
                            await PropertySelectionBottomSheet.show(
                              context,
                              properties: properties,
                            );

                        if (property != null) {
                          setState(() {
                            selectedProperty = property;
                          });
                        }
                      },
                    ),
                    SizedBox(height: AppSpacing.v32),
                    Text(
                      'نوع الموعد',
                      style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                    ),
                    SizedBox(height: AppSpacing.s4),
                    AppointmentTypeWidget(
                      onChanged: (value) {
                        setState(() {
                          appointmentType = value;
                        });
                      },
                    ),
                    SizedBox(height: AppSpacing.s32),
                    Text(
                      'حدد التاريخ',
                      style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                    ),
                    SizedBox(height: AppSpacing.s8),
                    Center(
                      child: CalendarWidget(
                        disablePastDates: true,
                        onDateSelected: (date) {
                          setState(() {
                            selectedDate = date;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: AppSpacing.s32),
                    TimeSelectionWidget(
                      selectedDate: selectedDate,
                      onChanged: (time) {
                        selectedTime = time;
                      },
                    ),
                    SizedBox(height: AppSpacing.s32),
                    Form(
                      key: formState,
                      child: Column(
                        children: [
                          AdditionalNotesWidget(
                            controller: name,
                            title: 'الاسم',
                            hintText: 'أدخل الاسم هنا...',
                            height: 46,
                            keyboardType: TextInputType.text,
                          ),
                          SizedBox(height: AppSpacing.v8),
                          AdditionalNotesWidget(
                            controller: email,
                            title: 'الايميل',
                            hintText: 'أدخل الايميل هنا...',
                            height: 46,
                            keyboardType: TextInputType.emailAddress,
                            validator: validators.email,
                          ),
                          SizedBox(height: AppSpacing.v8),
                          AdditionalNotesWidget(
                            controller: phone,
                            title: 'الهاتف',
                            hintText: 'أدخل رقم الهاتف هنا هنا...',
                            height: 46,
                            keyboardType: TextInputType.number,
                            validator: (value) =>
                                validators.phone(value, '+20'),
                          ),
                          SizedBox(height: AppSpacing.v8),
                          AdditionalNotesWidget(
                            controller: message,
                            title: 'رسالة',
                            hintText: 'أدخل الرسالة هنا...',
                            keyboardType: TextInputType.text,
                          ),
                          SizedBox(height: AppSpacing.v8),
                          AdditionalNotesWidget(
                            controller: notes,
                            title: 'ملاحظات إضافية',
                            hintText: 'أدخل أي ملاحظات خاصة بالموعد هنا...',
                            validator: (value) => null,
                            keyboardType: TextInputType.text,
                          ),
                          SizedBox(height: AppSpacing.s32),
                          CustomPrimaryButton(
                            isLoading:
                            state.inquiryStatus == InquiryStatus.loading ||
                                state.appointmentCreateStatus ==
                                    AppointmentCreateStatus.loading,
                            text: 'تأكيد الموعد',
                            onPressed: () async {
                              if (selectedProperty == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('من فضلك اختر العقار'),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }

                              if (selectedDate == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('من فضلك اختر تاريخ الموعد'),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              } else if (getScheduledDateTime().isBefore(
                                DateTime.now().toUtc(),
                              )) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'من فضلك اختر تاريخ ووقت في المستقبل',
                                    ),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }

                              if (!formState.currentState!.validate()) return;

                              final cubit = context.read<AppointmentCubit>();

                              await cubit.createInquiry(
                                propertyId: selectedProperty!.id,
                                contactName: name.text,
                                contactEmail: email.text,
                                contactPhone: phone.text,
                                message: message.text,
                              );

                              if (cubit.state.inquiryStatus !=
                                  InquiryStatus.success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      cubit.state.errorMessage ??
                                          'فشل إنشاء الاستفسار',
                                    ),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }

                              await cubit.createAppointment(
                                propertyInquiryId: cubit.state.inquiry!.id,
                                scheduledAtUtc: getScheduledDateTime(),
                                endsAtUtc: getEndsAtDateTime(),
                                method: appointmentType,
                                notes: notes.text.isEmpty ? '' : notes.text,
                              );

                              if (!context.mounted) return;

                              if (cubit.state.appointmentCreateStatus ==
                                  AppointmentCreateStatus.success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('تم إنشاء الموعد بنجاح'),
                                    backgroundColor: Colors.green,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );

                                Navigator.pop(context, true);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      cubit.state.errorMessage ??
                                          'فشل إنشاء الموعد',
                                    ),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            },
                            backgroundColor: AppColors.normalGold,
                            textColor: AppColors.colorTextBtn1,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: AppSpacing.s32),
                    SizedBox(height: AppSpacing.s32),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
