import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/basic_info/basic_info_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_media/property_media_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_pricing/property_pricing_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property/add_property_cubit.dart';
import 'package:real_estate_app/features/add_property/presentation/views/add_property_pricing_view.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_header.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/add_property_nav_buttons.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/media_upload/images_dropzone.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/media_upload/media_upload_section.dart';

class AddPropertyMediaView extends StatefulWidget {
  const AddPropertyMediaView({super.key});

  @override
  State<AddPropertyMediaView> createState() => _AddPropertyMediaViewState();
}

class _AddPropertyMediaViewState extends State<AddPropertyMediaView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _videoUrlController;

  bool _showMinImagesError = false;

  @override
  void initState() {
    super.initState();
    _videoUrlController = TextEditingController(
      text: context.read<PropertyMediaCubit>().state.videoUrl,
    );
  }

  @override
  void dispose() {
    _videoUrlController.dispose();
    super.dispose();
  }

  String? _validateOptionalVideoUrl(String? value) {
    if (value == null || value.trim().isEmpty) return null;

    final uri = Uri.tryParse(value.trim());
    final bool isValid =
        uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;

    return isValid ? null : 'يرجى إدخال رابط فيديو صحيح';
  }

  void _onNext() {
    final cubit = context.read<PropertyMediaCubit>();
    final bool hasEnoughImages = cubit.state.hasMinImages;
    final bool isFormValid = _formKey.currentState!.validate();

    if (!hasEnoughImages) {
      setState(() => _showMinImagesError = true);
    }
    if (!hasEnoughImages || !isFormValid) return;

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
          child: const AddPropertyPricingView(),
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
            AddPropertyHeader(currentStep: 2),
            SizedBox(height: AppSpacing.v24),
            Text(
              'اضافة صور العقار',
              style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                fontSize: 16,
                color: AppColors.colorTextPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.v4),
            Text(
              'أضف من 5 إلى 20 صورة عالية الجودة. الصور الجيدة تزيد فرص البيع بنسبة 80٪',
              style: AppTextStyles.cairoFont14SecondaryMediumW500(
                fontSize: 12,
                color: AppColors.colorTextSecondary,
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            ImagesDropzone(
              onPickImages: context.read<PropertyMediaCubit>().pickImages,
            ),
            SizedBox(height: AppSpacing.v24),
            MediaUploadSection(showMinImagesError: _showMinImagesError),
            SizedBox(height: AppSpacing.v24),
            Form(
              key: _formKey,
              child: CustomTextField(
                controller: _videoUrlController,
                onChanged: context.read<PropertyMediaCubit>().saveVideoUrl,
                label: 'رابط فيديو (اختياري)',
                hint: 'https://www.youtube.com/watch?v=...',
                fillColor: AppColors.lightGoldHover,
                textInputAction: TextInputAction.done,
                validator: _validateOptionalVideoUrl,
              ),
            ),
            SizedBox(height: AppSpacing.v32),
            AddPropertyNavButtons(
              onNext: _onNext,
              onPrevious: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
