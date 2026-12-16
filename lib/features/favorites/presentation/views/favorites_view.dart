import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../view_models/favorites_cubit.dart';
import '../view_models/favorites_state.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  static const Color backgroundColor = Color(0xFFF7F6F0);
  static const Color goldColor = Color(0xFFB9A666);
  static const Color navyColor = Color(0xFF17243B);

  int selectedCategory = 0;

  static const List<Map<String, String>> categories = [
    {'id': 'all', 'title': 'الكل'},
    {'id': 'land', 'title': 'أراضي'},
    {'id': 'villa', 'title': 'فلل'},
    {'id': 'apartment', 'title': 'شقق'},
  ];

  bool _matchesCategory(String propertyType, String categoryId) {
    if (categoryId == 'all') return true;

    final type = propertyType.trim().toLowerCase();

    switch (categoryId) {
      case 'land':
        return ['land', 'lands', 'ارض', 'أرض', 'أراضي', 'اراضي'].contains(type);

      case 'villa':
        return ['villa', 'villas', 'فيلا', 'فلل'].contains(type);

      case 'apartment':
        return [
          'apartment',
          'apartments',
          'flat',
          'flats',
          'شقة',
          'شقق',
        ].contains(type);

      default:
        return false;
    }
  }

  int _getCategoryCount(List<dynamic> favorites, String categoryId) {
    if (categoryId == 'all') return favorites.length;

    return favorites.where((favorite) {
      return _matchesCategory(favorite.propertyType, categoryId);
    }).length;
  }

  List<dynamic> _getFilteredFavorites(List<dynamic> favorites) {
    final categoryId = categories[selectedCategory]['id']!;

    if (categoryId == 'all') return favorites;

    return favorites.where((favorite) {
      return _matchesCategory(favorite.propertyType, categoryId);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: AppBar(
            backgroundColor: backgroundColor,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: navyColor,
                size: 22,
              ),
            ),
            title: Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                localizations.favorites,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  // Filter action will be implemented later.
                },
                icon: const Icon(
                  Icons.filter_alt_outlined,
                  color: navyColor,
                  size: 27,
                ),
              ),
            ],
          ),
        ),
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.status == FavoritesStatus.loading ||
              state.status == FavoritesStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == FavoritesStatus.failure) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(state.errorMessage ?? 'Something went wrong'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      context.read<FavoritesCubit>().loadFavorites();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final favorites = state.favorites;
          final filteredFavorites = _getFilteredFavorites(favorites);

          return Column(
            children: [
              _buildCategories(favorites),
              if (favorites.isEmpty)
                Expanded(child: _buildEmptyState(localizations))
              else if (filteredFavorites.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      'لا توجد عقارات في هذا التصنيف',
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: filteredFavorites.length,
                    itemBuilder: (context, index) {
                      final favorite = filteredFavorites[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        child: ListTile(
                          leading: favorite.images.isNotEmpty
                              ? Image.network(
                                  favorite.images.first,
                                  width: 75,
                                  height: 75,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      const Icon(Icons.home, size: 40),
                                )
                              : const Icon(Icons.home, size: 40),
                          title: Text(favorite.title),
                          subtitle: Text(favorite.location),
                          trailing: IconButton(
                            icon: const Icon(Icons.favorite, color: Colors.red),
                            onPressed: () {
                              context.read<FavoritesCubit>().removeFavorite(
                                favorite.id,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCategories(List<dynamic> favorites) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        textDirection: TextDirection.rtl,
        children: List.generate(categories.length, (index) {
          final category = categories[index];
          final categoryId = category['id']!;
          final isSelected = selectedCategory == index;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: isSelected ? goldColor : backgroundColor,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(color: goldColor, width: 1.5),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        category['title']!,
                        style: TextStyle(
                          color: isSelected ? Colors.white : navyColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${_getCategoryCount(favorites, categoryId)}',
                        style: TextStyle(
                          color: isSelected ? Colors.white : navyColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations localizations) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 35),
                Container(
                  width: 176,
                  height: 176,
                  decoration: const BoxDecoration(
                    color: goldColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 85,
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  localizations.noSavedProperties,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  localizations.addFavoritesHint,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 19,
                    height: 1.8,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 225,
                  height: 47,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: goldColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: const Text(
                      'تصفح العقارات',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}
