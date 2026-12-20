import 'package:real_estate_app/features/home/data/models/property_card_model.dart';

enum OwnerPropertiesStatus { loading, empty, success, failure }

class OwnerPropertiesState {
  const OwnerPropertiesState({
    this.status = OwnerPropertiesStatus.loading,
    this.items = const [],
    this.errorMessage,
    this.deletingPropertyId,
    this.deleteErrorMessage,
  });

  final OwnerPropertiesStatus status;
  final List<PropertyCardModel> items;
  final String? errorMessage;
  final String? deletingPropertyId;
  final String? deleteErrorMessage;
}
