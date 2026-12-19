import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';

import '../../../data/repositories/owner_properties_repository.dart';

class OwnerPropertiesState {
  const OwnerPropertiesState({
    this.items = const [],
    this.loading = false,
    this.failure,
  });

  final List<PropertyCardModel> items;
  final bool loading;
  final Failure? failure;
}

class OwnerPropertiesCubit extends Cubit<OwnerPropertiesState> {
  OwnerPropertiesCubit(this._repository) : super(const OwnerPropertiesState());

  final OwnerPropertiesRepository _repository;

  Future<void> loadProperties() async {
    if (isClosed || state.loading) return;
    emit(const OwnerPropertiesState(loading: true));
    try {
      final properties = <String, PropertyCardModel>{};
      var page = 0;
      var totalPages = 1;

      do {
        page++;
        final result = await _repository.getPage(page);
        if (isClosed) return;

        totalPages = result.totalPages;
        for (final property in result.items) {
          properties[property.id] = property;
        }
      } while (page < totalPages);

      emit(OwnerPropertiesState(items: properties.values.toList()));
    } catch (error) {
      if (isClosed) return;
      final failure = error is Failure ? error : ErrorHandler.handle(error);
      emit(OwnerPropertiesState(failure: failure));
    }
  }
}
