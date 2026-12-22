import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_details/edit_details_state.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditDetailsCubit extends Cubit<EditDetailsState> {
  EditDetailsCubit() : super(const EditDetailsState());

  void seed(EditDetailsState value) => emit(value);

  void updateAreaSize(double? value) =>
      emit(state.copyWith(areaSize: value, clearAreaSize: value == null));

  void selectAreaUnit(String value) => emit(state.copyWith(areaUnit: value));

  void updateBedrooms(int? value) => emit(
    state.copyWith(bedroomsCount: value, clearBedroomsCount: value == null),
  );

  void updateBathrooms(int? value) => emit(
    state.copyWith(bathroomsCount: value, clearBathroomsCount: value == null),
  );

  void updateFloor(int? value) =>
      emit(state.copyWith(floor: value, clearFloor: value == null));

  void selectFinishing(FilterOptionModel value) =>
      emit(state.copyWith(finishing: value));
}
