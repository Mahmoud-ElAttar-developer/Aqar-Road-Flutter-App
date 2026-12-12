import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/features/auth/presentation/views/login_page.dart';

import 'core/di/injection_container.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'core/localization/language_cubit.dart';
import 'core/localization/language_state.dart';
import 'core/theme/app_colors.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storageDirectory = await getApplicationDocumentsDirectory();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(storageDirectory.path),
  );

  await setupDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LanguageCubit>(),
      child: BlocBuilder<LanguageCubit, LanguageState>(
          builder: (context, state) {
            return ScreenUtilInit(
              designSize: const Size(390, 844),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (context, child) {
                return MaterialApp(
                  debugShowCheckedModeBanner: false,

                  locale: state.locale,

                  supportedLocales: const [Locale('ar'), Locale('en')],

                  localizationsDelegates: AppLocalizations
                      .localizationsDelegates,

                  theme: ThemeData(
                      scaffoldBackgroundColor: AppColors.lightGold),

                  home: const LoginPage(),
                );
              },
            );
          }
      ),
    );
  }
}
