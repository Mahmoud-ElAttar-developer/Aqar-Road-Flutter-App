import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/localization/language_cubit.dart';
import 'package:real_estate_app/core/localization/language_state.dart';
import 'package:real_estate_app/core/services/auth_session_manager.dart';
import 'package:real_estate_app/core/widgets/app_messenger.dart';
import 'package:real_estate_app/core/widgets/main_layout.dart';

import 'package:real_estate_app/features/auth/presentation/views/login_page.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/notifications/presentation/view_models/cubit/notifications_cubit.dart';
import 'package:real_estate_app/features/onboarding/presentation/views/onboarding_screen.dart';
import 'package:real_estate_app/features/onboarding/presentation/views/splash_screen.dart';

import 'package:real_estate_app/l10n/app_localizations.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory(
            (await getApplicationDocumentsDirectory()).path,
          ),
  );

  await setupDependencies();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription<void>? _sessionSubscription;

  @override
  void initState() {
    super.initState();

    _sessionSubscription = getIt<AuthSessionManager>().onSessionExpired.listen(
      _handleSessionExpired,
    );
  }

  void _handleSessionExpired(void _) {
    final navigator = rootNavigatorKey.currentState;

    if (navigator == null) return;

    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    _sessionSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<LanguageCubit>(create: (_) => getIt<LanguageCubit>()),
            BlocProvider<NotificationsCubit>(
              create: (_) => getIt<NotificationsCubit>(),
            ),
          ],
          child: BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, state) {
              return MaterialApp(
                navigatorKey: rootNavigatorKey,
                scaffoldMessengerKey: AppMessenger.key,
                debugShowCheckedModeBanner: false,
                locale: state.locale,
                supportedLocales: const [Locale('ar'), Locale('en')],
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                home: const StartupFlow(),
              );
            },
          ),
        );
      },
    );
  }
}

class StartupFlow extends StatefulWidget {
  const StartupFlow({super.key});

  @override
  State<StartupFlow> createState() => _StartupFlowState();
}

class _StartupFlowState extends State<StartupFlow> {
  bool _isCheckingSession = false;

  Future<void> _completeStartup() async {
    if (_isCheckingSession) return;

    _isCheckingSession = true;

    final isAuthenticated = await getIt<AuthRepository>().restoreSession();

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) =>
            isAuthenticated ? const MainLayout() : const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SplashScreen(onCompleted: _completeStartup);
  }
}
