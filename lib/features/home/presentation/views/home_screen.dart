import 'package:flutter/material.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/home/presentation/widgets/featured_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/hero_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/map_banner.dart';
import 'package:real_estate_app/features/home/presentation/widgets/search_bar_section.dart';
import 'package:real_estate_app/features/home/presentation/widgets/user_journy_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          bottom: false,
          child:CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child:  CustomAppBar(
                showNotifications: true,
                showMessages: true,
                showProfile: true,
                showLogo: true,

              )),
              SliverToBoxAdapter(child: const HeroSection()),
              SliverToBoxAdapter(child: const FeaturedSection()),
              SliverToBoxAdapter(child: const MapBanner()),
              SliverToBoxAdapter(child: const UserJourneySection()),



            ],
          ) )
    );
  }
}
