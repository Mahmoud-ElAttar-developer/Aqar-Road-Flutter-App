import '../../data/models/favorite_model.dart';

enum FavoritesStatus { initial, loading, success, failure }

class FavoritesState {
  final FavoritesStatus status;
  final List<FavoriteModel> favorites;
  final String? errorMessage;

  // Temporary IDs used to update favorite icons immediately.
  final Set<String> optimisticAddedIds;
  final Set<String> optimisticRemovedIds;

  const FavoritesState({
    this.status = FavoritesStatus.initial,
    this.favorites = const [],
    this.errorMessage,
    this.optimisticAddedIds = const {},
    this.optimisticRemovedIds = const {},
  });

  bool isFavorite(String propertyId) {
    if (optimisticAddedIds.contains(propertyId)) return true;
    if (optimisticRemovedIds.contains(propertyId)) return false;

    return favorites.any((favorite) => favorite.id == propertyId);
  }

  FavoritesState copyWith({
    FavoritesStatus? status,
    List<FavoriteModel>? favorites,
    String? errorMessage,
    bool clearErrorMessage = false,
    Set<String>? optimisticAddedIds,
    Set<String>? optimisticRemovedIds,
  }) {
    return FavoritesState(
      status: status ?? this.status,
      favorites: favorites ?? this.favorites,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
      optimisticAddedIds: optimisticAddedIds ?? this.optimisticAddedIds,
      optimisticRemovedIds: optimisticRemovedIds ?? this.optimisticRemovedIds,
    );
  }
}
