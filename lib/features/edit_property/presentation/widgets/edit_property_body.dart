import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_basic_info_section.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_details_section.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_location_section.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_media_section.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_pricing_section.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_summary_header.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

class EditPropertyBody extends StatefulWidget {
  const EditPropertyBody({super.key, this.shouldSyncServerImages = false});

  final bool shouldSyncServerImages;

  @override
  State<EditPropertyBody> createState() => _EditPropertyBodyState();
}

class _EditPropertyBodyState extends State<EditPropertyBody> {
  final Set<int> _expandedSections = {0};
  bool _hasSavedChangesToServer = false;
  bool _isSavingFlow = false;
  bool _isSeeding = false;
  late final Map<EditPropertyField, GlobalKey> _fieldKeys = {
    for (final field in EditPropertyField.values)
      field: GlobalKey(debugLabel: field.name),
  };

  @override
  void initState() {
    super.initState();
    final state = context.read<EditPropertyCubit>().state;
    if (state.status == EditPropertyStatus.loaded) _seedSections(state);
  }

  void _seedSections(EditPropertyState state) {
    _isSeeding = true;
    try {
      context.read<EditBasicInfoCubit>().seed(state.basicInfo);
      context.read<EditPricingCubit>().seed(state.pricing);
      context.read<EditDetailsCubit>().seed(state.details);
      context.read<EditLocationCubit>().seed(state.location);
      if (widget.shouldSyncServerImages) {
        context.read<EditPropertyMediaCubit>().setServerImages(
          state.serverImages,
        );
      }
    } finally {
      _isSeeding = false;
    }
  }

  void _onSectionChanged(BuildContext context) {
    if (_isSeeding) return;
    final cubit = context.read<EditPropertyCubit>();
    if (!cubit.state.hasValidated &&
        cubit.state.saveStatus == EditPropertySaveStatus.idle) {
      return;
    }
    cubit.syncFromSections(
      basicInfo: context.read<EditBasicInfoCubit>().state,
      pricing: context.read<EditPricingCubit>().state,
      details: context.read<EditDetailsCubit>().state,
      location: context.read<EditLocationCubit>().state,
    );
  }

  Future<void> _saveChanges() async {
    final cubit = context.read<EditPropertyCubit>();
    final mediaCubit = context.read<EditPropertyMediaCubit>();
    if (_isSavingFlow ||
        cubit.state.saveStatus == EditPropertySaveStatus.saving ||
        mediaCubit.state.isPickingImages ||
        mediaCubit.state.isUploadingMedia) {
      return;
    }

    final basic = context.read<EditBasicInfoCubit>().state;
    final pricing = context.read<EditPricingCubit>().state;
    final details = context.read<EditDetailsCubit>().state;
    final location = context.read<EditLocationCubit>().state;

    final invalidField = cubit.validateFields(
      basicInfo: basic,
      pricing: pricing,
      details: details,
      location: location,
    );
    if (invalidField != null) {
      _expandAndScrollTo(
        EditPropertyValidator.sectionFor(invalidField),
        _fieldKeys[invalidField]!,
      );
      return;
    }

    setState(() => _isSavingFlow = true);
    try {
      if (cubit.state.saveStatus != EditPropertySaveStatus.succeeded) {
        await cubit.saveProperty(
          basicInfo: basic,
          pricing: pricing,
          details: details,
          location: location,
        );
        if (!mounted) return;
      }

      if (cubit.state.saveStatus != EditPropertySaveStatus.succeeded) {
        _showSnackBar(cubit.state.saveErrorMessage ?? 'تعذر حفظ التغييرات');
        return;
      }

      if (mediaCubit.state.hasMediaChanges) {
        if (mediaCubit.state.hasPendingUploads) {
          setState(() => _expandedSections.add(4));
        }
        final result = await mediaCubit.saveMediaChanges(cubit.propertyId);
        if (!mounted) return;
        if (result.refreshedServerImages case final refreshed?) {
          cubit.syncServerImages(refreshed);
        }
        if (result.failedCount > 0) {
          _markPartialSave(
            result.uploadedCount > 0
                ? 'تم حفظ بيانات العقار ورفع ${result.uploadedCount} صور، وتعذر رفع ${result.failedCount} صور. يمكنك إعادة المحاولة'
                : 'تم حفظ بيانات العقار، ولكن تعذر رفع الصور الجديدة: ${result.errorMessage ?? 'حاول مرة أخرى'}',
          );
          return;
        }
        if (!result.succeeded) {
          _markPartialSave(
            result.uploadedCount == 0 && result.refreshedServerImages == null
                ? 'تم حفظ بيانات العقار فقط، ولم يتم حفظ تغييرات الصور'
                : result.errorMessage ??
                      'لم يتم حفظ تغييرات الصور، حاول مرة أخرى',
          );
          return;
        }
      }

      _showSnackBar('تم حفظ التغييرات بنجاح');
      if (Navigator.of(context).canPop()) Navigator.of(context).pop(true);
    } finally {
      if (mounted) setState(() => _isSavingFlow = false);
    }
  }

  void _markPartialSave(String message) {
    setState(() => _hasSavedChangesToServer = true);
    _showSnackBar(message);
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    (ScaffoldMessenger.of(
      context,
    )..hideCurrentSnackBar()).showSnackBar(SnackBar(content: Text(message)));
  }

  void _expandAndScrollTo(int section, GlobalKey targetKey) {
    setState(() => _expandedSections.add(section));
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final target = targetKey.currentContext;
      if (!mounted || target == null || !target.mounted) return;
      await Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 350),
        alignment: 0.12,
      );
    });
  }

  void _toggle(int index) => setState(() {
    if (!_expandedSections.remove(index)) _expandedSections.add(index);
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_hasSavedChangesToServer,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _hasSavedChangesToServer) {
          Navigator.of(context).pop(true);
        }
      },
      child: MultiBlocListener(
        listeners: [
          BlocListener<EditBasicInfoCubit, EditBasicInfoState>(
            listener: (context, state) {
              if (state.purpose != PropertyPurpose.rent) {
                context.read<EditPricingCubit>().clearRentPeriod();
              }
              _onSectionChanged(context);
            },
          ),
          BlocListener<EditPricingCubit, EditPricingState>(
            listener: (context, _) => _onSectionChanged(context),
          ),
          BlocListener<EditDetailsCubit, EditDetailsState>(
            listener: (context, _) => _onSectionChanged(context),
          ),
          BlocListener<EditLocationCubit, EditLocationState>(
            listener: (context, _) => _onSectionChanged(context),
          ),
        ],
        child: BlocConsumer<EditPropertyCubit, EditPropertyState>(
          listenWhen: (previous, current) =>
              (!_isSavingFlow &&
                  previous.saveStatus != current.saveStatus &&
                  current.saveStatus == EditPropertySaveStatus.failed) ||
              (current.status == EditPropertyStatus.loaded &&
                  previous.loadRevision != current.loadRevision),
          listener: (context, state) {
            if (state.status == EditPropertyStatus.loaded) _seedSections(state);
            if (!_isSavingFlow &&
                state.saveStatus == EditPropertySaveStatus.failed) {
              _showSnackBar(state.saveErrorMessage ?? 'تعذر حفظ التغييرات');
            }
          },
          builder: (context, state) {
            if (state.status == EditPropertyStatus.loading ||
                state.status == EditPropertyStatus.initial) {
              return const CustomLoadingIndicator(color: AppColors.normalGold);
            }
            if (state.status == EditPropertyStatus.loadFailure) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.loadErrorMessage ?? 'تعذر تحميل بيانات العقار',
                      textAlign: TextAlign.center,
                    ),
                    TextButton(
                      onPressed: context.read<EditPropertyCubit>().loadProperty,
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            }
            if (state.summary == null) {
              return const Center(child: Text('تعذر تحميل بيانات العقار'));
            }

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.v16,
              ),
              child: Column(
                key: ValueKey(state.loadRevision),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  EditPropertySummaryHeader(data: state.summary!),
                  SizedBox(height: AppSpacing.v12),
                  EditBasicInfoSection(
                    expanded: _expandedSections.contains(0),
                    onToggle: () => _toggle(0),
                    fieldKeys: _fieldKeys,
                  ),
                  SizedBox(height: AppSpacing.v12),
                  EditPricingSection(
                    expanded: _expandedSections.contains(1),
                    onToggle: () => _toggle(1),
                    fieldKeys: _fieldKeys,
                  ),
                  SizedBox(height: AppSpacing.v12),
                  EditDetailsSection(
                    expanded: _expandedSections.contains(2),
                    onToggle: () => _toggle(2),
                    fieldKeys: _fieldKeys,
                  ),
                  SizedBox(height: AppSpacing.v12),
                  EditLocationSection(
                    expanded: _expandedSections.contains(3),
                    onToggle: () => _toggle(3),
                    fieldKeys: _fieldKeys,
                  ),
                  SizedBox(height: AppSpacing.v12),
                  AbsorbPointer(
                    absorbing: _isSavingFlow,
                    child: EditMediaSection(
                      expanded: _expandedSections.contains(4),
                      onToggle: () => _toggle(4),
                    ),
                  ),
                  SizedBox(height: AppSpacing.v12),
                  BlocBuilder<EditPropertyMediaCubit, EditPropertyMediaState>(
                    buildWhen: (previous, current) =>
                        previous.isUploadingMedia != current.isUploadingMedia,
                    builder: (context, mediaState) => CustomPrimaryButton(
                      text: 'حفظ التغييرات',
                      icon: Icons.save_outlined,
                      backgroundColor: AppColors.normalBlue,
                      textColor: Colors.white,
                      width: double.infinity,
                      isLoading:
                          _isSavingFlow ||
                          state.saveStatus == EditPropertySaveStatus.saving ||
                          mediaState.isUploadingMedia,
                      onPressed: _saveChanges,
                    ),
                  ),
                  SizedBox(height: AppSpacing.v24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
