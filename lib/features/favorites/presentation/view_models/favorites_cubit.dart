import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/favorites_repository.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository repository;

  final Set<String> _updatingIds = {};

  FavoritesCubit({required this.repository}) : super(const FavoritesState());

  Future<void> initialize({required bool isLoggedIn}) async {
    if (isLoggedIn) {
      await loadFavorites();
      return;
    }

    emit(
      state.copyWith(
        status: FavoritesStatus.success,
        favorites: const [],
        optimisticAddedIds: const {},
        optimisticRemovedIds: const {},
        clearErrorMessage: true,
      ),
    );
  }

  Future<void> loadFavorites() async {
    emit(
      state.copyWith(status: FavoritesStatus.loading, clearErrorMessage: true),
    );

    try {
      final favorites = await repository.getFavorites();

      if (isClosed) return;

      emit(
        state.copyWith(
          status: FavoritesStatus.success,
          favorites: favorites,
          optimisticAddedIds: const {},
          optimisticRemovedIds: const {},
          clearErrorMessage: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      emit(
        state.copyWith(
          status: FavoritesStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> addFavorite(String propertyId) async {
    if (_updatingIds.contains(propertyId) || state.isFavorite(propertyId)) {
      return;
    }

    _updatingIds.add(propertyId);

    final addedIds = {...state.optimisticAddedIds, propertyId};
    final removedIds = {...state.optimisticRemovedIds}..remove(propertyId);

    emit(
      state.copyWith(
        optimisticAddedIds: addedIds,
        optimisticRemovedIds: removedIds,
        clearErrorMessage: true,
      ),
    );

    try {
      // First, send the add request.
      try {
        await repository.addFavorite(propertyId);
      } catch (error) {
        if (isClosed) return;

        final updatedAddedIds = {...state.optimisticAddedIds}
          ..remove(propertyId);

        emit(
          state.copyWith(
            optimisticAddedIds: updatedAddedIds,
            errorMessage: error.toString(),
          ),
        );
        return;
      }

      if (isClosed) return;

      // Refresh the list separately.
      try {
        final favorites = await repository.getFavorites();

        if (isClosed) return;

        final updatedAddedIds = {...state.optimisticAddedIds}
          ..remove(propertyId);

        emit(
          state.copyWith(
            status: FavoritesStatus.success,
            favorites: favorites,
            optimisticAddedIds: updatedAddedIds,
            clearErrorMessage: true,
          ),
        );
      } catch (error) {
        if (isClosed) return;

        // The server addition succeeded, so keep the optimistic state.
        emit(state.copyWith(errorMessage: error.toString()));
      }
    } finally {
      _updatingIds.remove(propertyId);
    }
  }

  Future<void> removeFavorite(String propertyId) async {
    if (_updatingIds.contains(propertyId) || !state.isFavorite(propertyId)) {
      return;
    }

    _updatingIds.add(propertyId);

    final previousFavorites = state.favorites;

    final updatedFavorites = previousFavorites
        .where((favorite) => favorite.id != propertyId)
        .toList();

    final addedIds = {...state.optimisticAddedIds}..remove(propertyId);

    final removedIds = {...state.optimisticRemovedIds, propertyId};

    emit(
      state.copyWith(
        favorites: updatedFavorites,
        optimisticAddedIds: addedIds,
        optimisticRemovedIds: removedIds,
        clearErrorMessage: true,
      ),
    );

    try {
      // First, send the remove request.
      try {
        await repository.removeFavorite(propertyId);
      } catch (error) {
        if (isClosed) return;

        final updatedRemovedIds = {...state.optimisticRemovedIds}
          ..remove(propertyId);

        emit(
          state.copyWith(
            favorites: previousFavorites,
            optimisticRemovedIds: updatedRemovedIds,
            errorMessage: error.toString(),
          ),
        );
        return;
      }

      if (isClosed) return;

      // Refresh the list separately.
      try {
        final favorites = await repository.getFavorites();

        if (isClosed) return;

        final updatedRemovedIds = {...state.optimisticRemovedIds}
          ..remove(propertyId);

        emit(
          state.copyWith(
            status: FavoritesStatus.success,
            favorites: favorites,
            optimisticRemovedIds: updatedRemovedIds,
            clearErrorMessage: true,
          ),
        );
      } catch (error) {
        if (isClosed) return;

        // The server removal succeeded, so keep the optimistic state.
        emit(state.copyWith(errorMessage: error.toString()));
      }
    } finally {
      _updatingIds.remove(propertyId);
    }
  }

  bool isFavorite(String propertyId) {
    return state.isFavorite(propertyId);
  }
}
