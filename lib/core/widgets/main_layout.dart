import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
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
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  int _currentIndex = 0;

  late final List<Widget> _pages = [
    const HomePage(),
    const OwnerPropertiesView(),
    const SizedBox.shrink(),
    const AppointmentsView(),
    const ProfileView(),
  ];

  Widget _buildMainTabs() {
    return IndexedStack(index: _currentIndex, children: _pages);
  }

  Future<void> _onNavigationTap(int index) async {
    final navigator = _navigatorKey.currentState;

    if (navigator == null) return;

    // Return to the main tabs before switching navigation items.
    if (navigator.canPop()) {
      navigator.popUntil((route) => route.isFirst);
    }

    if (index == 2) {
      final submitted = await navigator.push<bool>(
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

    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });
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
        body: Navigator(
          key: _navigatorKey,
          onGenerateRoute: (settings) {
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => _buildMainTabs(),
            );
          },
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _currentIndex,
          onTap: _onNavigationTap,
        ),
      ),
    );
  }
}
