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

  final List<Map<String, dynamic>> categories = [
    {'id': 'all', 'title': 'الكل', 'count': 12},
    {'id': 'land', 'title': 'أراضي', 'count': 2},
    {'id': 'villa', 'title': 'فلل', 'count': 4},
    {'id': 'apartment', 'title': 'شقق', 'count': 6},
  ];

  // Returns static counts for now.
  // Later, counts can be calculated from favorites
  // after adding the property type to FavoriteModel.
  int _getCategoryCount(Map<String, dynamic> category) {
    return category['count'] as int;
  }

  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().loadFavorites();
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

          return Column(
            children: [
              _buildCategories(),

              if (state.favorites.isEmpty)
                Expanded(child: _buildEmptyState(localizations))
              else
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: state.favorites.length,
                    itemBuilder: (context, index) {
                      final favorite = state.favorites[index];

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

  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        textDirection: TextDirection.rtl,
        children: List.generate(categories.length, (index) {
          final category = categories[index];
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
                    color: isSelected ? goldColor : Color(0xFFF7F6F0),
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(color: goldColor, width: 1.5),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        category['title'] as String,
                        style: TextStyle(
                          color: isSelected ? Colors.white : navyColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${_getCategoryCount(category)}',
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
