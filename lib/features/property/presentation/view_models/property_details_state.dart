import '../../data/models/property_details_model.dart';

enum PropertyDetailsStatus { loading, success, failure }

class PropertyDetailsState {
  final PropertyDetailsStatus status;
  final PropertyDetailsModel? property;
  final String? errorMessage;

  const PropertyDetailsState({
    this.status = PropertyDetailsStatus.loading,
    this.property,
    this.errorMessage,
  });
}
