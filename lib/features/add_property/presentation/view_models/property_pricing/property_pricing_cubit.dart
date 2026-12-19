import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import 'property_pricing_state.dart';

class PropertyPricingCubit extends Cubit<PropertyPricingState> {
  PropertyPricingCubit() : super(const PropertyPricingState());

  static final _pricePattern = RegExp(r'^(?:[0-9]+|[0-9]{1,3}(?:,[0-9]{3})+)$');

  static double? parsePriceText(String? text) {
    if (text == null || !_pricePattern.hasMatch(text)) return null;
    final parsed = double.tryParse(text.replaceAll(',', ''));
    return parsed != null && parsed.isFinite && parsed > 0 ? parsed : null;
  }

  void savePrice(String text) {
    final parsed = parsePriceText(text);
    if (parsed == state.price) return;
    emit(state.copyWith(price: parsed, clearPrice: parsed == null));
  }

  void setNegotiable(bool value) => emit(state.copyWith(isNegotiable: value));

  void setIncludesMaintenanceAndGarage(bool value) =>
      emit(state.copyWith(includesMaintenanceAndGarage: value));

  void togglePaymentOption(FilterOptionModel option) {
    final updated = {...state.paymentOptions}
      ..removeWhere((item) => item.id == option.id);
    if (updated.length == state.paymentOptions.length) updated.add(option);
    emit(state.copyWith(paymentOptions: updated));
  }
}
