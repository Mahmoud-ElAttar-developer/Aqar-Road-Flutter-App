import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_error_state.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_state.dart';
import 'package:real_estate_app/features/property/presentation/view_models/property_details_cubit.dart';
import 'package:real_estate_app/features/property/presentation/view_models/property_details_state.dart';
import 'package:real_estate_app/features/property/presentation/widgets/property_bottom_bar.dart';
import 'package:real_estate_app/features/property/presentation/widgets/property_features_row.dart';
import 'package:real_estate_app/features/property/presentation/widgets/property_images_slider.dart';
import 'package:real_estate_app/features/property/presentation/widgets/property_info_section.dart';
import 'package:real_estate_app/features/property/presentation/widgets/property_location_section.dart';
import 'package:real_estate_app/features/property/presentation/widgets/property_owner_card.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class PropertyDetailsView extends StatefulWidget {
  final String propertyId;

  const PropertyDetailsView({super.key, required this.propertyId});

  @override
  State<PropertyDetailsView> createState() => _PropertyDetailsViewState();
}

class _PropertyDetailsViewState extends State<PropertyDetailsView> {
  late final PropertyDetailsCubit _cubit = getIt<PropertyDetailsCubit>()
    ..loadProperty(widget.propertyId);

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  Future<void> _toggleFavorite({
    required BuildContext context,
    required FavoritesCubit favoritesCubit,
    required String propertyId,
    required bool isFavorite,
  }) async {
    final isLoggedIn = getIt<AuthRepository>().isLoggedIn();

    if (!isLoggedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to manage your favorites')),
      );
      return;
    }

    if (isFavorite) {
      await favoritesCubit.removeFavorite(propertyId);
    } else {
      await favoritesCubit.addFavorite(propertyId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final appBar = CustomAppBar(
      title: loc.propertyDetails,
      showBackButton: true,
      showShare: true,
    );

    return BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
      bloc: _cubit,
      builder: (context, state) {
        final property = state.property;

        if (state.status == PropertyDetailsStatus.loading) {
          return Scaffold(
            backgroundColor: AppColors.lightGold,
            appBar: appBar,
            body: CustomLoadingIndicator(color: AppColors.normalGold),
          );
        }

        if (state.status == PropertyDetailsStatus.failure || property == null) {
          return Scaffold(
            backgroundColor: AppColors.lightGold,
            appBar: appBar,
            body: CustomErrorState(
              message: state.errorMessage ?? loc.unknownError,
              retryLabel: loc.retry,
              onRetry: () => _cubit.loadProperty(widget.propertyId),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.lightGold,
          appBar: appBar,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PropertyImagesSlider(images: property.images),
                Padding(
                  padding: EdgeInsets.all(AppSpacing.s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PropertyInfoSection(property: property),
                      SizedBox(height: AppSpacing.v16),
                      PropertyFeaturesRow(property: property),
                      SizedBox(height: AppSpacing.v16),
                      PropertyLocationSection(property: property),
                      SizedBox(height: AppSpacing.v16),
                      PropertyOwnerCard(property: property),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Uses the same FavoritesCubit provided by MainLayout.
          bottomNavigationBar: BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, favoritesState) {
              final favoritesCubit = context.read<FavoritesCubit>();

              final isFavorite = favoritesState.favorites.any(
                (favorite) => favorite.id == property.id.toString(),
              );

              return PropertyBottomBar(
                isFavorite: isFavorite,
                onFavoritePressed: () => _toggleFavorite(
                  context: context,
                  favoritesCubit: favoritesCubit,
                  propertyId: property.id.toString(),
                  isFavorite: isFavorite,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
