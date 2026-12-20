import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import 'basic_info_state.dart';

class BasicInfoCubit extends Cubit<BasicInfoState> {
  BasicInfoCubit({required this.repository})
      : super(const BasicInfoState());

  final AddPropertyRepository repository;

  Future<void> loadOptions() async {
    emit(
      state.copyWith(
        status: BasicInfoStatus.loading,
        clearError: true,
        propertyTypes: const [],
      ),
    );

    try {
      final types = await repository.getActivePropertyTypes();

      if (isClosed) return;

      emit(
        state.copyWith(
          status: BasicInfoStatus.success,
          propertyTypes: types,
          clearError: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      emit(
        state.copyWith(
          status: BasicInfoStatus.error,
          propertyTypes: const [],
          errorMessage: 'تعذر تحميل أنواع العقارات. تأكدي من الاتصال بالإنترنت وحاولي مرة أخرى.',
        ),
      );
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