import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_media_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_header.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_nav_buttons.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/details_form.dart';

class AddPropertyDetailsView extends StatefulWidget {
  const AddPropertyDetailsView({super.key});

  @override
  State<AddPropertyDetailsView> createState() => _AddPropertyDetailsViewState();
}

class _AddPropertyDetailsViewState extends State<AddPropertyDetailsView> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _areaController;
  late final TextEditingController _bedroomsController;
  late final TextEditingController _bathroomsController;
  late final TextEditingController _floorController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _addressController;
  late final TextEditingController _postalCodeController;

  @override
  void initState() {
    super.initState();

    final state = context.read<PropertyDetailsCubit>().state;

    _areaController = TextEditingController(
      text: state.areaSqm?.toInt().toString() ?? '',
    );
    _bedroomsController = TextEditingController(
      text: state.bedrooms?.toString() ?? '',
    );
    _bathroomsController = TextEditingController(
      text: state.bathrooms?.toString() ?? '',
    );
    _floorController = TextEditingController(
      text: state.floor?.toString() ?? '',
    );
    _descriptionController = TextEditingController(text: state.description);
    _addressController = TextEditingController(text: state.propertyAddress);
    _postalCodeController = TextEditingController(text: state.postalCode);
  }

  @override
  void dispose() {
    _areaController.dispose();
    _bedroomsController.dispose();
    _bathroomsController.dispose();
    _floorController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  void _saveDetails() {
    context.read<PropertyDetailsCubit>().saveDetails(
      areaSqm: double.tryParse(_areaController.text),
      bedrooms: int.tryParse(_bedroomsController.text),
      bathrooms: int.tryParse(_bathroomsController.text),
      floor: int.tryParse(_floorController.text),
      description: _descriptionController.text,
      propertyAddress: _addressController.text,
      postalCode: _postalCodeController.text,
    );
  }

  void _onPrevious() {
    Navigator.pop(context);
  }

  void _onNext() {
    if (!_formKey.currentState!.validate()) return;

    _saveDetails();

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
          child: const AddPropertyMediaView(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) _saveDetails();
      },
      child: Scaffold(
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
              const AddPropertyHeader(currentStep: 1),
              SizedBox(height: AppSpacing.v24),
              Form(
                key: _formKey,
                child: DetailsForm(
                  areaController: _areaController,
                  bedroomsController: _bedroomsController,
                  bathroomsController: _bathroomsController,
                  floorController: _floorController,
                  descriptionController: _descriptionController,
                  addressController: _addressController,
                  postalCodeController: _postalCodeController,
                ),
              ),
              SizedBox(height: AppSpacing.v32),
              AddPropertyNavButtons(onNext: _onNext, onPrevious: _onPrevious),
            ],
          ),
        ),
      ),
    );
  }
}
