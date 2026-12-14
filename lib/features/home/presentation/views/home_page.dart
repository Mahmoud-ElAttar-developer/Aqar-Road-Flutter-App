import 'package:flutter/material.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/home/presentation/widgets/featured_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/hero_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/map_banner.dart';
import 'package:real_estate_app/features/home/presentation/widgets/user_journy_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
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
            const SliverToBoxAdapter(child: HeroSection()),
            const SliverToBoxAdapter(child: FeaturedSection()),
            const SliverToBoxAdapter(child: MapBanner()),
            const SliverToBoxAdapter(child: UserJourneySection()),
          ],
        ),
      ),
    );
  }
}
