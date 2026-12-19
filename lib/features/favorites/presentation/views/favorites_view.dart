import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../home/data/models/property_card_model.dart';
import '../../../home/presentation/widgets/featured_section.dart';
import '../../data/models/favorite_model.dart';
import '../view_models/favorites_cubit.dart';
import '../view_models/favorites_state.dart';
import '../../../home/presentation/view_models/home_cubit.dart';
import '../../../home/presentation/views/category_properties_view.dart';

import 'package:real_estate_app/core/di/injection_container.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  static const Color backgroundColor = Color(0xFFF7F6F0);
  static const Color goldColor = Color(0xFFB9A666);
  static const Color navyColor = Color(0xFF17243B);

  static const int collapsedCategoryCount = 4;

  int selectedCategory = 0;
  bool isCategoriesExpanded = false;

  static const List<Map<String, String>> categories = [
    {'id': 'all', 'en': 'All', 'ar': 'الكل'},
    {'id': 'Apartment', 'en': 'Apartment', 'ar': 'شقة'},
    {'id': 'Chalet', 'en': 'Chalet', 'ar': 'شاليه'},
    {'id': 'Commercial', 'en': 'Commercial', 'ar': 'تجاري'},
    {'id': 'Duplex', 'en': 'Duplex', 'ar': 'دوبلكس'},
    {'id': 'House', 'en': 'House', 'ar': 'منزل'},
    {'id': 'Land', 'en': 'Land', 'ar': 'أرض'},
    {'id': 'Office', 'en': 'Office', 'ar': 'مكتب'},
    {'id': 'Penthouse', 'en': 'Penthouse', 'ar': 'بنتهاوس'},
    {'id': 'Shop', 'en': 'Shop', 'ar': 'محل'},
    {'id': 'Studio', 'en': 'Studio', 'ar': 'استوديو'},
    {'id': 'Townhouse', 'en': 'Townhouse', 'ar': 'تاون هاوس'},
    {'id': 'Twin House', 'en': 'Twin House', 'ar': 'توين هاوس'},
    {'id': 'Villa', 'en': 'Villa', 'ar': 'فيلا'},
  ];

  bool get _isArabic => Localizations.localeOf(context).languageCode == 'ar';

  String _text({required String ar, required String en}) {
    return _isArabic ? ar : en;
  }

  bool _matchesCategory(String propertyType, String categoryId) {
    if (categoryId == 'all') return true;

    return propertyType.trim().toLowerCase() == categoryId.trim().toLowerCase();
  }

  String _getCategoryTitle(Map<String, String> category) {
    return category[_isArabic ? 'ar' : 'en']!;
  }

  int _getCategoryCount(List<FavoriteModel> favorites, String categoryId) {
    if (categoryId == 'all') return favorites.length;

    return favorites.where((favorite) {
      return _matchesCategory(favorite.propertyType, categoryId);
    }).length;
  }

  List<FavoriteModel> _getFilteredFavorites(List<FavoriteModel> favorites) {
    final categoryId = categories[selectedCategory]['id']!;

    if (categoryId == 'all') return favorites;

    return favorites.where((favorite) {
      return _matchesCategory(favorite.propertyType, categoryId);
    }).toList();
  }

  PropertyCardModel _toPropertyCardModel(FavoriteModel favorite) {
    return PropertyCardModel(
      id: favorite.id,
      title: favorite.title,
      purpose: favorite.purpose,
      status: favorite.status,
      propertyType: favorite.propertyType,
      price: favorite.price,
      currency: favorite.currency,
      areaSize: favorite.areaSqm,
      bedroomsCount: favorite.bedrooms ?? 0,
      bathroomsCount: favorite.bathrooms ?? 0,
      primaryImage: favorite.primaryImage,
      city: favorite.city,
      state: favorite.state,
      publishedAtUtc: favorite.publishedAt,
      isFavorited: true,
    );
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
                  Text(
                    state.errorMessage ??
                        _text(
                          ar: 'حدث خطأ غير متوقع',
                          en: 'Something went wrong',
                        ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      context.read<FavoritesCubit>().loadFavorites();
                    },
                    child: Text(_text(ar: 'إعادة المحاولة', en: 'Retry')),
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
                Expanded(
                  child: Center(
                    child: Text(
                      _text(
                        ar: 'لا توجد عقارات في هذا التصنيف',
                        en: 'No properties found in this category',
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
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
                    padding: EdgeInsets.fromLTRB(14.w, 8.h, 14.w, 16.h),
                    itemCount: filteredFavorites.length,
                    itemBuilder: (context, index) {
                      final favorite = filteredFavorites[index];

                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: PropertyCard(
                          property: _toPropertyCardModel(favorite),
                          width: double.infinity,
                          imageHeight: 165.h,
                          savedAt: favorite.savedAt,
                          bedroomsLabel:
                              favorite.bedrooms?.toString() ??
                              _text(ar: 'غير محدد', en: 'Not specified'),
                          bathroomsLabel:
                              favorite.bathrooms?.toString() ??
                              _text(ar: 'غير محدد', en: 'Not specified'),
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

  Widget _buildCategories(List<FavoriteModel> favorites) {
    final visibleCount = isCategoriesExpanded
        ? categories.length
        : collapsedCategoryCount;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visibleCount,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              mainAxisExtent: 52,
            ),
            itemBuilder: (context, index) {
              final category = categories[index];
              final categoryId = category['id']!;
              final isSelected = selectedCategory == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? goldColor : backgroundColor,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(color: goldColor, width: 1.5),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _getCategoryTitle(category),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isSelected ? Colors.white : navyColor,
                          fontSize: 12,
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
              );
            },
          ),
          TextButton.icon(
            onPressed: () {
              setState(() {
                isCategoriesExpanded = !isCategoriesExpanded;
              });
            },
            icon: Icon(
              isCategoriesExpanded
                  ? Icons.keyboard_arrow_up
                  : Icons.keyboard_arrow_down,
              color: goldColor,
            ),
            label: Text(
              isCategoriesExpanded
                  ? _text(ar: 'عرض أقل', en: 'Show Less')
                  : _text(ar: 'عرض المزيد', en: 'Show More'),
              style: const TextStyle(
                color: goldColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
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
                    Icons.favorite_border_outlined,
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
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => BlocProvider<HomeCubit>(
                            create: (_) => getIt<HomeCubit>()..loadProperties(),
                            child: const CategoryPropertiesView(),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: goldColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: Text(
                      _text(ar: 'تصفح العقارات', en: 'Browse Properties'),
                      style: const TextStyle(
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
