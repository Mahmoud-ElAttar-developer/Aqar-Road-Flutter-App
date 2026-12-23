import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/property_details/property_details_cubit.dart'
    as add_property;
import 'package:real_estate_app/features/property/data/repositories/property_repository.dart';
import 'package:real_estate_app/features/property/presentation/view_models/property_details_cubit.dart'
    as property_feature;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await setupDependencies();
  });

  tearDownAll(() async {
    await GetIt.instance.reset();
  });

  test(
    'registers property feature and add-property Cubits separately',
    () async {
      final propertyCubit = getIt<property_feature.PropertyDetailsCubit>();
      final addPropertyCubit = getIt<add_property.PropertyDetailsCubit>();

      expect(propertyCubit.propertyRepository, isA<PropertyRepository>());

      await propertyCubit.close();
      await addPropertyCubit.close();
    },
  );
}
