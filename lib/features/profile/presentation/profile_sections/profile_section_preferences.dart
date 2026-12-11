import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../views/help_and_support/help_and_support_screen.dart';
import '../views/privacy_policy_view.dart';
import '../views/terms_screen.dart';
import '../widgets/widgets_menu_card/profile_menu_item.dart';
import '../widgets/widgets_menu_card/profile_section.dart';


class ProfileSectionPreferences extends StatelessWidget {
  const ProfileSectionPreferences({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileSection(
          title: 'الإعدادات والمساعدة',
          children: [
            ProfileMenuItem(
              title: 'المساعدة والدعم',
              icon: const Icon(Icons.help_outline),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HelpAndSupportScreen(),
                  ),
                );
              },
            ),
            const Divider(),
            ProfileMenuItem(
              title: 'الشروط والأحكام',
              icon: const Icon(Icons.description_outlined),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TermsScreen(),
                  ),
                );
              },
            ),
            const Divider(),
            ProfileMenuItem(
              title: 'سياسة الخصوصية',
              icon: const Icon(Icons.privacy_tip_outlined),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PrivacyPolicyView(),
                  ),
                );              },
            ),
          ],
        ),
        SizedBox(height: 42.h),
      ],
    );
  }
}
