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
import 'package:real_estate_app/features/appointments/presentation/views/appointments_view.dart';
import 'package:real_estate_app/features/my_properties/presentation/views/my_properties_view.dart';
import 'package:real_estate_app/features/onboarding/presentation/views/onboarding_screen.dart';
import 'package:real_estate_app/features/onboarding/presentation/views/splash_screen.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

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

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocProvider(
          create: (_) => getIt<LanguageCubit>(),
          child: BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, state) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                locale: state.locale,
                supportedLocales: const [Locale('ar'), Locale('en')],
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                // home: Builder(
                //   builder: (context) {
                //     return SplashScreen(
                //       onCompleted: () {
                //         Navigator.of(context).pushReplacement(
                //           MaterialPageRoute(
                //             builder: (_) => const OnboardingScreen(),
                //           ),
                //         );
                //       },
                //     );
                //   },
                // ),
                home: MyPropertiesView(),
              );
            },
          ),
        );
      },
    );
  }
}
