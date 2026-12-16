import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/favorites_repository.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository repository;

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
        state.copyWith(status: FavoritesStatus.success, favorites: favorites),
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
    try {
      await repository.addFavorite(propertyId);

      if (isClosed) return;

      final favorites = await repository.getFavorites();

      if (isClosed) return;

      emit(
        state.copyWith(
          status: FavoritesStatus.success,
          favorites: favorites,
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

  Future<void> removeFavorite(String propertyId) async {
    try {
      await repository.removeFavorite(propertyId);

      if (isClosed) return;

      final favorites = await repository.getFavorites();

      if (isClosed) return;

      emit(
        state.copyWith(
          status: FavoritesStatus.success,
          favorites: favorites,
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

  bool isFavorite(String propertyId) {
    return state.favorites.any((favorite) => favorite.id == propertyId);
  }
}
