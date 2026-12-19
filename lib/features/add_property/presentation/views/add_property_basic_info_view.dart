import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_details_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_header.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_nav_buttons.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/basic_info_form.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

class AddPropertyBasicInfoView extends StatelessWidget {
  const AddPropertyBasicInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<BasicInfoCubit>()..loadOptions()),
        BlocProvider(create: (_) => getIt<PropertyDetailsCubit>()),
        BlocProvider(create: (_) => getIt<PropertyMediaCubit>()),
        BlocProvider(create: (_) => getIt<PropertyPricingCubit>()),
        BlocProvider(create: (_) => getIt<AddPropertyCubit>()),
      ],
      child: const _BasicInfoScreen(),
    );
  }
}

class _BasicInfoScreen extends StatefulWidget {
  const _BasicInfoScreen();

  @override
  State<_BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<_BasicInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;

  bool _showSelectionErrors = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: context.read<BasicInfoCubit>().state.title,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _onNext() {
    final cubit = context.read<BasicInfoCubit>();

    final bool isFormValid = _formKey.currentState!.validate();

    final bool hasSelections =
        cubit.state.propertyType != null &&
        cubit.state.purpose != null &&
        (cubit.state.purpose != PropertyPurpose.rent ||
            cubit.state.rentPeriod != null);

    if (!hasSelections) {
      setState(() => _showSelectionErrors = true);
    }

    if (!isFormValid || !hasSelections) return;

    cubit.saveBasicInfo(title: _titleController.text);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider.value(value: context.read<BasicInfoCubit>()),
            BlocProvider.value(value: context.read<PropertyDetailsCubit>()),
            BlocProvider.value(value: context.read<PropertyMediaCubit>()),
            BlocProvider.value(value: context.read<PropertyPricingCubit>()),
            BlocProvider.value(value: context.read<AddPropertyCubit>()),
          ],
          child: const AddPropertyDetailsView(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGold,
      appBar: const CustomAppBar(title: 'اضف عقار', showBackButton: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.v16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AddPropertyHeader(currentStep: 0),

            SizedBox(height: AppSpacing.v24),

            Form(
              key: _formKey,
              child: BasicInfoForm(
                titleController: _titleController,
                showSelectionErrors: _showSelectionErrors,
              ),
            ),

            SizedBox(height: AppSpacing.v32),

            AddPropertyNavButtons(onNext: _onNext),
          ],
        ),
      ),
    );
  }
}
