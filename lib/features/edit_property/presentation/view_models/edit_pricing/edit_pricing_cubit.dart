import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_pricing/edit_pricing_state.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPricingCubit extends Cubit<EditPricingState> {
  EditPricingCubit() : super(const EditPricingState());

  void seed(EditPricingState value) => emit(value);

  void updatePrice(double? value) =>
      emit(state.copyWith(price: value, clearPrice: value == null));

  void selectCurrency(String value) => emit(state.copyWith(currency: value));

  void selectRentPeriod(String value) =>
      emit(state.copyWith(rentPeriod: value));

  void clearRentPeriod() {
    if (state.rentPeriod != null) {
      emit(state.copyWith(clearRentPeriod: true));
    }
  }

  void setNegotiable(bool value) => emit(state.copyWith(isNegotiable: value));

  void togglePaymentOption(FilterOptionModel value) {
    final updated = {...state.paymentOptions};
    if (!updated.remove(value)) updated.add(value);
    emit(state.copyWith(paymentOptions: Set.unmodifiable(updated)));
  }
}
