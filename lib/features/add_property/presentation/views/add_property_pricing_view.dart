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
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_state.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property/add_property_state.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_header.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_nav_buttons.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_success_dialog.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/pricing_card.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

/// Step 4 of the add property flow (pricing and payment options).
class AddPropertyPricingView extends StatefulWidget {
  const AddPropertyPricingView({super.key});

  @override
  State<AddPropertyPricingView> createState() => _AddPropertyPricingViewState();
}

class _AddPropertyPricingViewState extends State<AddPropertyPricingView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _priceController = TextEditingController(
      text: context.read<PropertyPricingCubit>().state.formattedPrice,
    );
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  String? _validatePrice(String? value) {
    if (PropertyPricingCubit.parsePriceText(value) == null) {
      return 'يرجى إدخال السعر الإجمالي المطلوب';
    }
    return null;
  }

  void _onPublish() {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<AddPropertyCubit>();
    if (cubit.state.isPublishing || cubit.state.isPublished) return;

    final pricing = context.read<PropertyPricingCubit>()
      ..savePrice(_priceController.text);
    cubit.publishProperty(
      basic: context.read<BasicInfoCubit>().state,
      details: context.read<PropertyDetailsCubit>().state,
      pricing: pricing.state,
      media: context.read<PropertyMediaCubit>(),
    );
  }

  void _showSuccessDialog() {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    AddPropertySuccessDialog.show(
      context,
      onReturnToDashboard: () => navigator.popUntil((route) => route.isFirst),
      onViewProperty: () {
        navigator.popUntil((route) => route.isFirst);
        messenger.showSnackBar(
          const SnackBar(content: Text('سيتم تفعيل عرض العقار قريباً')),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyPricingCubit>();

    return BlocListener<AddPropertyCubit, AddPropertyState>(
      listenWhen: (previous, current) =>
          (!previous.isPublished && current.isPublished) ||
          (current.publishError != null &&
              (previous.publishError != current.publishError ||
                  (previous.isPublishing && !current.isPublishing))),
      listener: (context, state) {
        if (state.isPublished) {
          _showSuccessDialog();
          return;
        }
        final error = state.publishError;
        if (error != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(error)));
        }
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
              const AddPropertyHeader(currentStep: 3),

              SizedBox(height: AppSpacing.v24),

              Form(
                key: _formKey,
                child: PricingCard(
                  priceController: _priceController,
                  onPriceChanged: cubit.savePrice,
                  priceValidator: _validatePrice,
                ),
              ),

              SizedBox(height: AppSpacing.v24),

              BlocBuilder<PropertyPricingCubit, PropertyPricingState>(
                buildWhen: (previous, current) =>
                    previous.paymentOptions != current.paymentOptions,
                builder: (context, state) {
                  return CustomSelectableChips<FilterOptionModel>(
                    label: 'خيارات السداد (إختياري)',
                    options: state.availablePaymentOptions,
                    labelOf: (option) => option.name,
                    selectedItems: state.paymentOptions,
                    columns: 3,
                    itemHeight: 40,
                    onSelected: cubit.togglePaymentOption,
                  );
                },
              ),

              SizedBox(height: AppSpacing.v32),

              BlocBuilder<AddPropertyCubit, AddPropertyState>(
                buildWhen: (previous, current) =>
                    previous.isPublishing != current.isPublishing ||
                    previous.isPublished != current.isPublished,
                builder: (context, state) {
                  return AddPropertyNavButtons(
                    onNext: _onPublish,
                    onPrevious: () {
                      if (!state.isPublishing) Navigator.pop(context);
                    },
                    nextText: 'نشر الإعلان',
                    isNextLoading: state.isPublishing,
                    isNextEnabled: !state.isPublishing && !state.isPublished,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
