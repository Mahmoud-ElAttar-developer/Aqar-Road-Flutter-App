import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../../data/models/search_properties_query.dart';
import '../view_models/property_types/property_types_cubit.dart';
import '../view_models/search/search_cubit.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/search_results.dart';
import '../widgets/sort_bottom_sheet.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key, this.openFilterOnStart = false});

  final bool openFilterOnStart;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<SearchCubit>()),
        BlocProvider(
          create: (_) => getIt<PropertyTypesCubit>()..loadPropertyTypes(),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            l10n.searchAndResults,
            style: AppTextStyles.cairoFont16BlueBoldW700(),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Column(
            spacing: AppSpacing.v12,
            children: [
              _SearchControls(openFilterOnStart: openFilterOnStart),
              const Expanded(child: SearchResults()),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchControls extends StatefulWidget {
  const _SearchControls({required this.openFilterOnStart});

  final bool openFilterOnStart;

  @override
  State<_SearchControls> createState() => _SearchControlsState();
}

class _SearchControlsState extends State<_SearchControls> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.openFilterOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openFilters();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _showSheet<T>(Widget child, ValueChanged<T> apply) async {
    final result = await showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => child,
    );
    if (mounted && result != null) apply(result);
  }

  void _openFilters() {
    final cubit = context.read<SearchCubit>();
    _showSheet<SearchFilters>(
      BlocProvider.value(
        value: context.read<PropertyTypesCubit>(),
        child: FilterBottomSheet(initialFilters: cubit.state.activeFilters),
      ),
      cubit.applyFilters,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();
    return Row(
      spacing: AppSpacing.s8,
      children: [
        Expanded(
          child: ValueListenableBuilder(
            valueListenable: _controller,
            builder: (context, value, _) => CustomTextField(
              controller: _controller,
              hint: AppLocalizations.of(context)!.searchLocationHint,
              borderRadius: 12.r,
              fillColor: AppColors.lightGrey.withValues(alpha: 0.5),
              onChanged: cubit.updateSearchQuery,
              prefixIcon: Icon(
                Icons.search,
                color: AppColors.colorTextSecondary,
                size: 20.sp,
              ),
              suffixIcon: value.text.isEmpty
                  ? null
                  : IconButton(
                      icon: Icon(
                        Icons.close,
                        color: AppColors.colorTextSecondary,
                        size: 18.sp,
                      ),
                      onPressed: () {
                        _controller.clear();
                        cubit.updateSearchQuery('');
                      },
                    ),
            ),
          ),
        ),
        _actionButton(
          icon: Icons.swap_vert,
          background: AppColors.lightBlue,
          color: AppColors.normalBlue,
          onPressed: () => _showSheet<SearchSortOption>(
            SortBottomSheet(currentSort: cubit.state.currentSort),
            cubit.selectSort,
          ),
        ),
        _actionButton(
          icon: Icons.tune,
          background: AppColors.normalGold,
          color: Colors.white,
          onPressed: _openFilters,
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color background,
    required Color color,
    required VoidCallback onPressed,
  }) => IconButton(
    onPressed: onPressed,
    icon: Icon(icon, size: 22.sp),
    style: IconButton.styleFrom(
      backgroundColor: background,
      foregroundColor: color,
      fixedSize: Size(46.w, 46.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),
  );
}
