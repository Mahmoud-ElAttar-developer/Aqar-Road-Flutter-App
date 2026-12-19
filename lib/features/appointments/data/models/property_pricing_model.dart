class PropertyPricingModel {
  final double price;
  final String currency;
  final String? rentPeriod;

  const PropertyPricingModel({
    required this.price,
    required this.currency,
    required this.rentPeriod,
  });

  factory PropertyPricingModel.fromJson(Map<String, dynamic> json) {
    return PropertyPricingModel(
      price: (json['price'] as num?)?.toDouble() ?? 0,
      currency: json['currency'] ?? '',
      rentPeriod: json['rentPeriod'],
    );
  }

  Map<String, dynamic> toJson() => {
    'price': price,
    'currency': currency,
    'rentPeriod': rentPeriod,
  };
}
