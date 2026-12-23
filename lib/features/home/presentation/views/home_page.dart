import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/home/presentation/view_models/home_cubit.dart';
import 'package:real_estate_app/features/home/presentation/widgets/categories_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/featured_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/hero_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/map_banner.dart';
import 'package:real_estate_app/features/home/presentation/widgets/user_journy_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeCubit>()..loadProperties(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: AppColors.lightGoldHover,
            body: SafeArea(
              bottom: false,
              child: RefreshIndicator(
                color: AppColors.normalGold,
                onRefresh: () =>
                    context.read<HomeCubit>().loadProperties(refresh: true),
                child: const CustomScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: CustomAppBar(
                        showNotifications: true,
                        showMessages: true,
                        showFavorites: true,
                        showProfile: true,
                        showLogo: true,
                      ),
                    ),
                    SliverToBoxAdapter(child: HeroSection()),
                    SliverToBoxAdapter(child: CategoriesSection()),
                    SliverToBoxAdapter(child: FeaturedSection()),
                    SliverToBoxAdapter(child: MapBanner()),
                    SliverToBoxAdapter(child: UserJourneySection()),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
