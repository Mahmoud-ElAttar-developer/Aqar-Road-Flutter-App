import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

import '../basic_info/basic_info_state.dart';
import '../property_details/property_details_state.dart';
import '../property_media/property_media_cubit.dart';
import '../property_pricing/property_pricing_state.dart';
import 'add_property_state.dart';

class AddPropertyCubit extends Cubit<AddPropertyState> {
  AddPropertyCubit({required this.repository})
    : super(const AddPropertyState());
  final AddPropertyRepository repository;

  Future<void> publishProperty({
    required BasicInfoState basic,
    required PropertyDetailsState details,
    required PropertyPricingState pricing,
    required PropertyMediaCubit media,
  }) async {
    if (isClosed || media.isClosed || state.isPublishing || state.isPublished) {
      return;
    }

    if (basic.title.trim().isEmpty ||
        basic.propertyType == null ||
        basic.purpose == null ||
        details.city == null ||
        details.governorate == null ||
        details.propertyAddress.trim().isEmpty ||
        details.areaSqm == null ||
        pricing.price == null ||
        details.description.trim().isEmpty) {
      emit(
        state.copyWith(
          publishError: 'من فضلك تأكدي من استكمال البيانات المطلوبة',
        ),
      );
      return;
    }

    if (pricing.price! <= 0 || details.areaSqm! <= 0) {
      emit(
        state.copyWith(publishError: 'السعر والمساحة يجب أن يكونا أكبر من صفر'),
      );
      return;
    }

    if (basic.purpose == PropertyPurpose.rent &&
        (basic.rentPeriod == null || basic.rentPeriod!.isEmpty)) {
      emit(state.copyWith(publishError: 'من فضلك اختاري مدة الإيجار'));
      return;
    }

    final uuidPattern = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
    );

    if (!uuidPattern.hasMatch(basic.propertyType!.id)) {
      emit(
        state.copyWith(
          publishError: 'نوع العقار المختار غير مرتبط ببيانات السيرفر',
        ),
      );
      return;
    }

    if (!media.state.hasMinImages) {
      emit(
        state.copyWith(
          publishError:
              'من فضلك أضيفي ${media.state.imageRules.minImages} صور على الأقل',
        ),
      );
      return;
    }

    emit(state.copyWith(isPublishing: true, clearPublishError: true));

    try {
      var createdProperty = state.publishedProperty;
      if (createdProperty == null) {
        final request = AddPropertyRequestModel(
          title: basic.title.trim(),
          description: details.description.trim(),
          propertyTypeId: basic.propertyType!.id,
          purpose: basic.purpose!,
          price: pricing.price!,
          currency: 'EGP',
          rentPeriod: basic.rentPeriod,
          areaSize: details.areaSqm!,
          areaUnit: details.areaUnit,
          bedroomsCount: details.bedrooms,
          bathroomsCount: details.bathrooms,
          address: details.propertyAddress.trim(),
          city: details.city!.name,
          state: details.governorate!.name,
          country: details.country == 'مصر' ? 'Egypt' : details.country,
          postalCode: details.postalCode.isEmpty ? null : details.postalCode,
          latitude: details.latitude,
          longitude: details.longitude,
        );

        createdProperty = await repository.createProperty(request);
        if (isClosed) return;

        // Preserve created property ID before media/status steps so retries never duplicate it.
        emit(state.copyWith(publishedProperty: createdProperty));
      }

      if (!media.state.allMediaUploaded) {
        final mediaUploaded = await media.uploadMediaForProperty(
          createdProperty.id,
        );
        if (isClosed) return;

        if (!mediaUploaded || !media.state.allMediaUploaded) {
          emit(
            state.copyWith(
              isPublishing: false,
              publishError:
                  media.state.mediaUploadError ??
                  'تعذر رفع بعض الصور، حاولي مرة أخرى',
            ),
          );
          return;
        }
      }

      final currentState = await repository.getPropertyPublicationState(
        createdProperty.id,
      );
      if (isClosed) return;

      final normalizedState = currentState.trim().toLowerCase();
      if (normalizedState == 'draft') {
        await repository.updatePropertyStatus(
          propertyId: createdProperty.id,
          targetStatus: 'PendingReview',
          reason: 'The property is ready for admin review.',
        );
        if (isClosed) return;

        createdProperty = createdProperty.copyWith(
          publicationState: 'PendingReview',
        );
      } else if (normalizedState == 'pendingreview') {
        createdProperty = createdProperty.copyWith(
          publicationState: currentState.trim(),
        );
      } else {
        emit(
          state.copyWith(
            isPublishing: false,
            publishError:
                'تعذر إتمام النشر لأن حالة العقار الحالية هي $currentState',
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          isPublishing: false,
          isPublished: true,
          publishedProperty: createdProperty,
          clearPublishError: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final failure = ErrorHandler.handle(error);
      emit(state.copyWith(isPublishing: false, publishError: failure.message));
    }
  }
}
