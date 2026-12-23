import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_empty_state.dart';
import 'package:real_estate_app/core/widgets/custom_error_state.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../logic/search_query_mapper.dart';
import '../view_models/search/search_cubit.dart';
import '../view_models/search/search_state.dart';
import 'search_result_card.dart';
import 'sort_bottom_sheet.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<SearchCubit>();
    return BlocConsumer<SearchCubit, SearchState>(
      listenWhen: (_, state) =>
          state.status == SearchStatus.success && state.errorMessage != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.errorMessage!),
            action: SnackBarAction(
              label: l10n.retry,
              onPressed: cubit.loadMore,
            ),
          ),
        );
      },
      builder: (context, state) => switch (state.status) {
        SearchStatus.initial => const SizedBox.shrink(),
        SearchStatus.loading => const CustomLoadingIndicator(),
        SearchStatus.failure => CustomErrorState(
          title: state.errorMessage ?? l10n.searchErrorFallback,
          retryLabel: l10n.retry,
          onRetry: cubit.retry,
        ),
        SearchStatus.success || SearchStatus.loadingMore => Column(
          spacing: AppSpacing.v12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: AppSpacing.s8,
              children: [
                Flexible(
                  child: Text(
                    l10n.availableResultsCount(state.totalCount),
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
                  ),
                ),
                Flexible(
                  child: Text(
                    SortBottomSheet.labelOf(state.currentSort, l10n),
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
                  ),
                ),
              ],
            ),
            Expanded(
              child: state.properties.isEmpty
                  ? CustomEmptyState(
                      icon: Icons.search_off_rounded,
                      title: l10n.noMatchingProperties,
                      description: l10n.tryAdjustingFilters,
                    )
                  : _list(state, cubit),
            ),
          ],
        ),
      },
    );
  }

  Widget _list(SearchState state, SearchCubit cubit) {
    final properties = state.properties;
    final loadingMore = state.status == SearchStatus.loadingMore;
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: (event) {
        if (event.metrics.extentAfter <= 200) cubit.loadMore();
        return false;
      },
      child: ListView.builder(
        itemCount: properties.length + (loadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == properties.length) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.v12),
              child: const CustomLoadingIndicator(size: 24),
            );
          }
          return SearchResultCard(
            property: SearchQueryMapper.toLegacyCardMap(properties[index]),
          );
        },
      ),
    );
  }
}
