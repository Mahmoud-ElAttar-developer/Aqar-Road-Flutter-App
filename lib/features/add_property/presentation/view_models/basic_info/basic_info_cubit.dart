import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import 'basic_info_state.dart';

class BasicInfoCubit extends Cubit<BasicInfoState> {
  BasicInfoCubit({required this.repository}) : super(BasicInfoState());
  final AddPropertyRepository repository;

  Future<void> loadOptions() async {
    try {
      final types = await repository.getActivePropertyTypes();
      if (!isClosed) emit(state.copyWith(propertyTypes: types));
    } catch (_) {
      // Keep the initial mock types when the request fails.
    }
  }

  void selectPropertyType(FilterOptionModel type) {
    emit(state.copyWith(propertyType: type));
  }

  void selectPurpose(PropertyPurpose purpose) {
    emit(
      state.copyWith(
        purpose: purpose,
        clearRentPeriod: purpose != PropertyPurpose.rent,
      ),
    );
  }

  void selectRentPeriod(String rentPeriod) {
    emit(state.copyWith(rentPeriod: rentPeriod));
  }

  void saveBasicInfo({required String title}) {
    emit(state.copyWith(title: title.trim()));
  }
}
