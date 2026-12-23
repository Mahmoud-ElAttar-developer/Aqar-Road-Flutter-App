import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/widgets/auth_required_dialog.dart';
import 'package:real_estate_app/core/widgets/custom_bottom_nav_bar.dart';
import 'package:real_estate_app/features/appointments/presentation/views/appointments_view.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/core/services/token_storage.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/home/presentation/views/home_page.dart';
import 'package:real_estate_app/features/profile/presentation/views/profile_view.dart';

import '../../features/add_property/presentation/views/add_property_basic_info_view.dart';
import '../../features/add_property/presentation/views/owner_properties_view.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  late final List<Widget> _pages = [
    const HomePage(),
    const OwnerPropertiesView(),
    const SizedBox.shrink(),
    const AppointmentsView(),
    const ProfileView(),
  ];

  Future<void> _handleNavigation(int index) async {
    if (index == 0) {
      setState(() => _currentIndex = 0);
      return;
    }

    final canProceed = await AuthRequiredDialog.show(context);

    if (!mounted || !canProceed) return;

    if (index == 2 && _isCurrentUserBuyer()) {
      final isArabic = Localizations.localeOf(context).languageCode == 'ar';

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              isArabic
                  ? 'إضافة العقارات متاحة لحسابات البائعين فقط.'
                  : 'Only sellers can add properties.',
            ),
          ),
        );

      return;
    }

    if (index == 2) {
      final submitted = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/add-property'),
          builder: (_) => const AddPropertyBasicInfoView(),
        ),
      );

      if (!mounted) return;

      if (submitted == true) {
        setState(() {
          _pages[1] = OwnerPropertiesView(key: UniqueKey());
          _currentIndex = 1;
        });
      }

      return;
    }

    setState(() => _currentIndex = index);
  }

  bool _isCurrentUserBuyer() {
    final token = getIt<TokenStorage>().getToken();

    if (token == null || token.isEmpty) return false;

    try {
      final parts = token.split('.');
      if (parts.length != 3) return false;

      final normalizedPayload = base64Url.normalize(parts[1]);
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(normalizedPayload)),
      );

      if (payload is! Map<String, dynamic>) return false;

      const roleClaimNames = {
        'role',
        'roles',
        'userrole',
        'user_role',
        'http://schemas.microsoft.com/ws/2008/06/identity/claims/role',
      };

      for (final entry in payload.entries) {
        final key = entry.key.toLowerCase();
        final isRoleClaim =
            roleClaimNames.contains(key) || key.endsWith('/role');

        if (!isRoleClaim) continue;

        final values = entry.value is List
            ? (entry.value as List).map((value) => value.toString())
            : [entry.value.toString()];

        if (values.any((value) => value.trim().toLowerCase() == 'buyer')) {
          return true;
        }
      }
    } catch (_) {
      // If the token has no readable role claim, keep the existing navigation flow.
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final favoritesCubit = getIt<FavoritesCubit>();
        final isLoggedIn = getIt<AuthRepository>().isLoggedIn();

        favoritesCubit.initialize(isLoggedIn: isLoggedIn);

        return favoritesCubit;
      },
      child: Scaffold(
        body: IndexedStack(index: _currentIndex, children: _pages),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _currentIndex,
          onTap: _handleNavigation,
        ),
      ),
    );
  }
}
