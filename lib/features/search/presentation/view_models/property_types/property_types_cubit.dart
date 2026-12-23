import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/error_handler.dart';
import '../../../data/repositories/search_repository.dart';
import 'property_types_state.dart';

class PropertyTypesCubit extends Cubit<PropertyTypesState> {
  PropertyTypesCubit(this._repository) : super(const PropertyTypesState());

  final SearchRepository _repository;
  final _cancelToken = CancelToken();

  Future<void> loadPropertyTypes() async {
    if (state.status == PropertyTypesStatus.loading) return;
    emit(const PropertyTypesState(status: PropertyTypesStatus.loading));

    try {
      final types = await _repository.getActivePropertyTypeOptions(
        cancelToken: _cancelToken,
      );
      if (isClosed) return;
      emit(
        PropertyTypesState(
          status: PropertyTypesStatus.success,
          items: List.unmodifiable(types),
        ),
      );
    } catch (error) {
      if (isClosed || error is DioException && CancelToken.isCancel(error)) {
        return;
      }
      final unauthorized = ErrorHandler.handle(error).statusCode == 401;
      emit(
        PropertyTypesState(
          status: unauthorized
              ? PropertyTypesStatus.authRequired
              : PropertyTypesStatus.failure,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _cancelToken.cancel();
    return super.close();
  }
}
