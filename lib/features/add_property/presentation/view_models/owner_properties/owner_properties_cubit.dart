import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';

import '../../../data/repositories/owner_properties_repository.dart';
import 'owner_properties_state.dart';

export 'owner_properties_state.dart';

class OwnerPropertiesCubit extends Cubit<OwnerPropertiesState> {
  OwnerPropertiesCubit(this._repository) : super(const OwnerPropertiesState());

  final OwnerPropertiesRepository _repository;
  bool _isLoading = false;

  Future<void> loadProperties() async {
    if (isClosed || _isLoading || state.deletingPropertyId != null) return;
    _isLoading = true;
    emit(const OwnerPropertiesState(status: OwnerPropertiesStatus.loading));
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

      final items = properties.values.toList();
      emit(
        OwnerPropertiesState(
          status: items.isEmpty
              ? OwnerPropertiesStatus.empty
              : OwnerPropertiesStatus.success,
          items: items,
        ),
      );
    } catch (error) {
      if (isClosed) return;
      emit(
        OwnerPropertiesState(
          status: OwnerPropertiesStatus.failure,
          errorMessage: _mapErrorMessage(error),
        ),
      );
    } finally {
      _isLoading = false;
    }
  }

  Future<void> deleteProperty(String propertyId) async {
    if (isClosed || _isLoading || state.deletingPropertyId != null) return;
    emit(
      OwnerPropertiesState(
        status: state.status,
        items: state.items,
        deletingPropertyId: propertyId,
      ),
    );
    try {
      await _repository.deleteProperty(propertyId);
      if (isClosed) return;

      final updatedItems = state.items
          .where((property) => property.id != propertyId)
          .toList();
      emit(
        OwnerPropertiesState(
          status: updatedItems.isEmpty
              ? OwnerPropertiesStatus.empty
              : OwnerPropertiesStatus.success,
          items: updatedItems,
        ),
      );
    } catch (error) {
      if (isClosed) return;
      emit(
        OwnerPropertiesState(
          status: state.status,
          items: state.items,
          deleteErrorMessage: _mapErrorMessage(error),
        ),
      );
    }
  }

  String _mapErrorMessage(Object error) {
    final failure = error is Failure ? error : ErrorHandler.handle(error);
    return switch (failure.statusCode) {
      401 => 'سجّل الدخول لعرض عقاراتك',
      403 => 'ليس لديك صلاحية',
      _ =>
        failure.isConnectionError
            ? 'لا يوجد اتصال بالإنترنت'
            : 'حدث خطأ غير متوقع',
    };
  }
}
