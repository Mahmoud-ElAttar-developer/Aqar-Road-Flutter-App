import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory temporaryDirectory;

  setUp(() async {
    // Reset GetIt before each test.
    await getIt.reset();

    // Mock SharedPreferences.
    SharedPreferences.setMockInitialValues({});

    // Initialize temporary HydratedBloc storage.
    temporaryDirectory = await Directory.systemTemp.createTemp();

    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(temporaryDirectory.path),
    );

    // Register application dependencies.
    await setupDependencies();
  });

  tearDown(() async {
    // Reset registered dependencies.
    await getIt.reset();
  });

  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
