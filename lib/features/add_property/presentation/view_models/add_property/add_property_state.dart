import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';

class AddPropertyState {
  const AddPropertyState({
    this.isPublishing = false,
    this.isPublished = false,
    this.publishError,
    this.publishedProperty,
  });
  final bool isPublishing;
  final bool isPublished;
  final String? publishError;
  final AddPropertyResponseModel? publishedProperty;

  AddPropertyState copyWith({
    bool? isPublishing,
    bool? isPublished,
    String? publishError,
    bool clearPublishError = false,
    AddPropertyResponseModel? publishedProperty,
  }) {
    return AddPropertyState(
      isPublishing: isPublishing ?? this.isPublishing,
      isPublished: isPublished ?? this.isPublished,
      publishError: clearPublishError
          ? null
          : publishError ?? this.publishError,
      publishedProperty: publishedProperty ?? this.publishedProperty,
    );
  }
}
