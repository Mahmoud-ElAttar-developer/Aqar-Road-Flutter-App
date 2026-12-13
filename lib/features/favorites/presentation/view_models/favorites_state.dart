import '../../data/models/favorite_model.dart';

enum FavoritesStatus { initial, loading, success, failure }

class FavoritesState {
  final FavoritesStatus status;
  final List<FavoriteModel> favorites;
  final String? errorMessage;

  const FavoritesState({
    this.status = FavoritesStatus.initial,
    this.favorites = const [],
    this.errorMessage,
  });

  FavoritesState copyWith({
    FavoritesStatus? status,
    List<FavoriteModel>? favorites,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return FavoritesState(
      status: status ?? this.status,
      favorites: favorites ?? this.favorites,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
