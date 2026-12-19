import 'package:intl/intl.dart';
import 'package:tafkeet/tafkeet.dart';
import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class PropertyPricingState {
  const PropertyPricingState({
    this.price,
    this.isNegotiable = false,
    this.includesMaintenanceAndGarage = false,
    this.paymentOptions = const {},
  });
  final double? price;
  final bool isNegotiable;
  final bool includesMaintenanceAndGarage;
  final Set<FilterOptionModel> paymentOptions;
  List<FilterOptionModel> get availablePaymentOptions =>
      AddPropertyMockData.options.paymentOptions;

  static final _numberFormat = NumberFormat('#,##0', 'en');
  bool get _hasPrice => (price ?? 0) > 0;

  String get formattedPrice =>
      _hasPrice ? _numberFormat.format(price!.round()) : '';

  String? get priceInWords => _hasPrice
      ? Tafkeet.convert(
          price!.roundToDouble(),
          lang: Language.ar,
          currency: Currency.EGP,
          suffix: 'فقط لا غير',
        )
      : null;

  PropertyPricingState copyWith({
    double? price,
    bool clearPrice = false,
    bool? isNegotiable,
    bool? includesMaintenanceAndGarage,
    Set<FilterOptionModel>? paymentOptions,
  }) {
    return PropertyPricingState(
      price: clearPrice ? null : price ?? this.price,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      includesMaintenanceAndGarage:
          includesMaintenanceAndGarage ?? this.includesMaintenanceAndGarage,
      paymentOptions: paymentOptions ?? this.paymentOptions,
    );
  }
}
