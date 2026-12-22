import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPricingState {
  const EditPricingState({
    this.price,
    this.currency = '',
    this.rentPeriod,
    this.isNegotiable = false,
    this.paymentOptions = const {},
  });

  final double? price;
  final String currency;
  final String? rentPeriod;
  final bool isNegotiable;
  final Set<FilterOptionModel> paymentOptions;

  EditPricingState copyWith({
    double? price,
    bool clearPrice = false,
    String? currency,
    String? rentPeriod,
    bool clearRentPeriod = false,
    bool? isNegotiable,
    Set<FilterOptionModel>? paymentOptions,
  }) {
    return EditPricingState(
      price: clearPrice ? null : price ?? this.price,
      currency: currency ?? this.currency,
      rentPeriod: clearRentPeriod ? null : rentPeriod ?? this.rentPeriod,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      paymentOptions: paymentOptions ?? this.paymentOptions,
    );
  }
}
