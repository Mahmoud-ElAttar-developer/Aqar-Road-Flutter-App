import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/localization/language_cubit.dart';
import 'package:real_estate_app/core/localization/language_state.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../../../help_and_legal/presentation/views/help_and_support_view.dart';
import '../../../help_and_legal/presentation/views/privacy_policy_view.dart';
import '../../../help_and_legal/presentation/views/terms_view.dart';
import 'profile_menu_item.dart';
import 'profile_section.dart';

class ProfileSectionPreferences extends StatelessWidget {
  const ProfileSectionPreferences({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        ProfileSection(
          title: loc.settingsAndHelp,
          children: [
            BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, state) {
                final isArabic = state.locale.languageCode == 'ar';

                return ProfileMenuItem(
                  title: loc.language,
                  icon: const Icon(Icons.language),
                  onTap: () {
                    context.read<LanguageCubit>().changeLanguage(
                      isArabic ? 'en' : 'ar',
                    );
                  },
                );
              },
            ),
            const Divider(),
            ProfileMenuItem(
              title: loc.helpAndSupport,
              icon: const Icon(Icons.help_outline),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HelpAndSupportView(),
                  ),
                );
              },
            ),
            const Divider(),
            ProfileMenuItem(
              title: loc.termsAndConditions,
              icon: const Icon(Icons.description_outlined),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TermsView()),
                );
              },
            ),
            const Divider(),
            ProfileMenuItem(
              title: loc.privacyPolicy,
              icon: const Icon(Icons.privacy_tip_outlined),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PrivacyPolicyView(),
                  ),
                );
              },
            ),
          ],
        ),
        SizedBox(height: 42.h),
      ],
    );
  }
}
