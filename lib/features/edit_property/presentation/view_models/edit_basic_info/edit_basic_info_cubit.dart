import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_type_option.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_basic_info/edit_basic_info_state.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditBasicInfoCubit extends Cubit<EditBasicInfoState> {
  EditBasicInfoCubit() : super(const EditBasicInfoState());

  void seed(EditBasicInfoState value) => emit(value);

  void updateTitle(String value) => emit(state.copyWith(title: value));

  void updateDescription(String value) =>
      emit(state.copyWith(description: value));

  void selectPropertyType(FilterOptionModel value) {
    final resolvedType = state.propertyTypeOptions.firstWhere(
      (option) => option.id == value.id,
      orElse: () => value,
    );
    final isResidential = resolvedType is EditPropertyTypeOption
        ? resolvedType.isResidential
        : null;

    emit(
      state.copyWith(
        propertyType: resolvedType,
        propertyTypeIsResidential: isResidential,
        clearPropertyTypeIsResidential: isResidential == null,
      ),
    );
  }

  void selectPurpose(PropertyPurpose value) {
    emit(
      state.copyWith(
        purpose: value,
        clearPurpose: value == PropertyPurpose.unknown,
      ),
    );
  }
}
