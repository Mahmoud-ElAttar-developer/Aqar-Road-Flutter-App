import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/error_handler.dart';
import '../../data/repositories/property_repository.dart';
import 'property_details_state.dart';

class PropertyDetailsCubit extends Cubit<PropertyDetailsState> {
  final PropertyRepository propertyRepository;

  PropertyDetailsCubit({required this.propertyRepository})
    : super(const PropertyDetailsState());

  Future<void> loadProperty(String id) async {
    emit(const PropertyDetailsState(status: PropertyDetailsStatus.loading));

    try {
      final property = await propertyRepository.getPropertyDetails(id);
      if (isClosed) return;

      emit(
        PropertyDetailsState(
          status: PropertyDetailsStatus.success,
          property: property,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final failure = ErrorHandler.handle(error);
      emit(
        PropertyDetailsState(
          status: PropertyDetailsStatus.failure,
          errorMessage: failure.message,
        ),
      );
    }
  }
}
