import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/localization/language_cubit.dart';
import 'package:real_estate_app/core/localization/language_state.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../widgets/onboarding_page_content.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.onGuestPressed, this.onStarted});

  final VoidCallback? onGuestPressed;
  final VoidCallback? onStarted;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  int _currentPage = 0;

  final List<String> _images = const [
    'assets/images/onboarding_screen1.jpg',
    'assets/images/onboarding_screen2.jpg',
    'assets/images/onboarding_screen3.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  void _changePage(int index) {
    if (index < 0 || index >= _images.length) {
      return;
    }

    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _handlePageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _toggleLanguage(LanguageState state) {
    final currentLanguage = state.locale.languageCode;
    final newLanguage = currentLanguage == 'ar' ? 'en' : 'ar';

    context.read<LanguageCubit>().changeLanguage(newLanguage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, languageState) {
        final localizations = AppLocalizations.of(context)!;

        final titles = [
          localizations.luxuryStartsHere,
          localizations.searchPropertyEasily,
          localizations.investWithConfidence,
        ];

        final descriptions = [
          localizations.contactBestAgents,
          localizations.selectedProperties,
          localizations.trustedOpportunities,
        ];

        final languageLabel = languageState.locale.languageCode == 'ar'
            ? 'EN'
            : 'AR';

        return Scaffold(
          body: PageView.builder(
            controller: _pageController,
            itemCount: _images.length,
            onPageChanged: _handlePageChanged,
            itemBuilder: (context, index) {
              return OnboardingPageContent(
                imagePath: _images[index],
                title: titles[index],
                description: descriptions[index],
                languageLabel: languageLabel,
                currentPage: _currentPage,
                pageCount: _images.length,
                showBackButton: index > 0,
                onBackPressed: () => _changePage(index - 1),
                onLanguagePressed: () => _toggleLanguage(languageState),
                onGuestPressed: widget.onGuestPressed ?? () {},
                onStarted: widget.onStarted ?? () {},
              );
            },
          ),
        );
      },
    );
  }
}
