import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_location/edit_location_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_body.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';

class EditPropertyView extends StatelessWidget {
  const EditPropertyView({
    super.key,
    this.propertyId = '',
    this.property,
    this.initialServerImages = const [],
    this.repository,
    this.mediaCubit,
    this.isDemoPreview = false,
  });

  final String propertyId;
  final PropertyCardModel? property;
  final List<EditPropertyServerImage> initialServerImages;
  final EditPropertyRepository? repository;
  final EditPropertyMediaCubit? mediaCubit;
  final bool isDemoPreview;

  @override
  Widget build(BuildContext context) {
    final resolvedRepository = isDemoPreview
        ? null
        : (repository ?? getIt<EditPropertyRepository>());
    final EditPropertyMediaRepository? mediaRepository =
        resolvedRepository is EditPropertyMediaRepository
        ? resolvedRepository as EditPropertyMediaRepository
        : null;
    final shouldSyncServerImages =
        !isDemoPreview && mediaCubit == null && initialServerImages.isEmpty;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => EditPropertyCubit(
            propertyId: propertyId,
            repository: resolvedRepository,
            property: property,
            isDemoData: isDemoPreview,
          )..loadProperty(),
        ),
        BlocProvider(create: (_) => EditBasicInfoCubit()),
        BlocProvider(create: (_) => EditPricingCubit()),
        BlocProvider(create: (_) => EditDetailsCubit()),
        BlocProvider(create: (_) => EditLocationCubit()),
        if (mediaCubit case final cubit?)
          BlocProvider<EditPropertyMediaCubit>.value(value: cubit)
        else
          BlocProvider(
            create: (_) => EditPropertyMediaCubit(
              propertyId: propertyId,
              repository: mediaRepository,
              serverImages: initialServerImages,
            ),
          ),
      ],
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: AppColors.lightGold,
          appBar: const CustomAppBar(title: 'تعديل العقار', showBackButton: true),
          body: EditPropertyBody(
            shouldSyncServerImages: shouldSyncServerImages,
          ),
        ),
      ),
    );
  }
}
