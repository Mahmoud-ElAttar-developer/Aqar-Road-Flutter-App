import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/app_messenger.dart';
import 'package:real_estate_app/core/widgets/custom_dialogs.dart';
import 'package:real_estate_app/features/edit_property/presentation/views/edit_property_view.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../view_models/owner_properties/owner_properties_cubit.dart';
import '../widgets/add_property_loading.dart';
import '../widgets/owner_property_card.dart';

class OwnerPropertiesView extends StatelessWidget {
  const OwnerPropertiesView({super.key});

  Future<void> _confirmDelete(BuildContext context, String propertyId) async {
    final loc = AppLocalizations.of(context)!;

    final confirmed = await CustomDialogs.showConfirmation(
      context: context,
      title: loc.deletePropertyTitle,
      message: loc.confirmDeleteProperty,
      confirmLabel: loc.deletePropertyAction,
      cancelLabel: loc.cancelAction,
      confirmColor: AppColors.errorNotification,
    );

    if (confirmed == true && context.mounted) {
      context.read<OwnerPropertiesCubit>().deleteProperty(propertyId);
    }
  }

  Future<void> _editProperty(
    BuildContext context,
    PropertyCardModel property,
  ) async {
    final didSave = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) =>
            EditPropertyView(propertyId: property.id, property: property),
      ),
    );

    if (didSave == true && context.mounted) {
      await context.read<OwnerPropertiesCubit>().loadProperties();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) => getIt<OwnerPropertiesCubit>()..loadProperties(),
      child: Container(
        color: AppColors.lightGold,
        child: SafeArea(
          child: BlocConsumer<OwnerPropertiesCubit, OwnerPropertiesState>(
            listenWhen: (previous, current) =>
                (current.deleteErrorMessage != null &&
                    previous.deleteErrorMessage !=
                        current.deleteErrorMessage) ||
                (previous.deletingPropertyId != null &&
                    current.deletingPropertyId == null &&
                    current.deleteErrorMessage == null),
            listener: (context, state) {
              if (state.deleteErrorMessage != null) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(state.deleteErrorMessage!)),
                  );
                return;
              }

              AppMessenger.showSuccess(loc.propertyDeletedSuccessfully);
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(AppSpacing.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loc.ownerPropertiesTitle,
                          style:
                              AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                                fontSize: 18.sp,
                                color: AppColors.colorTextPrimary,
                              ),
                        ),
                        SizedBox(height: AppSpacing.v16),
                        Text(
                          loc.manageYourProperties,
                          style: AppTextStyles.cairoFont14PrimaryRegularW400(
                            fontSize: 16.sp,
                            color: const Color(0xFF43474E),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: switch (state.status) {
                      OwnerPropertiesStatus.loading => Center(
                        child: AddPropertyLoading(size: 42.r),
                      ),
                      OwnerPropertiesStatus.failure => Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              state.errorMessage ?? loc.unknownError,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 14.sp),
                            ),
                            TextButton(
                              onPressed: context
                                  .read<OwnerPropertiesCubit>()
                                  .loadProperties,
                              child: Text(
                                loc.retry,
                                style: TextStyle(fontSize: 14.sp),
                              ),
                            ),
                          ],
                        ),
                      ),
                      OwnerPropertiesStatus.empty => Center(
                        child: Text(
                          loc.noPropertiesFound,
                          style: TextStyle(fontSize: 14.sp),
                        ),
                      ),
                      OwnerPropertiesStatus.success => ListView.separated(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.s16,
                        ),
                        itemCount: state.items.length,
                        separatorBuilder: (_, _) =>
                            SizedBox(height: AppSpacing.v16),
                        itemBuilder: (context, index) {
                          final property = state.items[index];

                          return OwnerPropertyCard(
                            property: property,
                            isDeleting: state.deletingPropertyId == property.id,
                            onEdit: () => _editProperty(context, property),
                            onDelete: () =>
                                _confirmDelete(context, property.id),
                          );
                        },
                      ),
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
