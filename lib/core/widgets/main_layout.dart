import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/widgets/auth_required_dialog.dart';
import 'package:real_estate_app/core/widgets/custom_bottom_nav_bar.dart';
import 'package:real_estate_app/features/appointments/presentation/views/appointments_view.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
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
