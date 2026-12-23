import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_selectable_chips.dart';
import 'package:real_estate_app/features/search/presentation/logic/search_query_mapper.dart';
import 'package:real_estate_app/features/search/presentation/widgets/filter_location_section.dart';
import 'package:real_estate_app/features/search/presentation/widgets/filter_property_type_section.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../../data/models/search_properties_query.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key, required this.initialFilters});

  final SearchFilters initialFilters;

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  static final _priceFormatter = CurrencyTextInputFormatter.currency(
    locale: 'en',
    symbol: '',
    decimalDigits: 0,
    enableNegative: false,
    maintainCursorPosition: true,
  );

  final _formKey = GlobalKey<FormState>();
  final _minPrice = TextEditingController();
  final _maxPrice = TextEditingController();
  final _minArea = TextEditingController();
  final _maxArea = TextEditingController();

  String? _purpose;
  String? _propertyTypeId;
  String? _country;
  String? _state;
  String? _city;

  @override
  void initState() {
    super.initState();
    _setFilters(widget.initialFilters);
  }

  void _setFilters(SearchFilters filters) {
    _purpose = filters.purpose;
    _propertyTypeId = filters.propertyTypeId;
    _country = filters.country;
    _state = filters.state;
    _city = filters.city;
    _minPrice.text = SearchQueryMapper.formatInitialNumber(
      filters.minPrice,
      grouped: true,
    );
    _maxPrice.text = SearchQueryMapper.formatInitialNumber(
      filters.maxPrice,
      grouped: true,
    );
    _minArea.text = SearchQueryMapper.formatInitialNumber(filters.minArea);
    _maxArea.text = SearchQueryMapper.formatInitialNumber(filters.maxArea);
  }

  @override
  void dispose() {
    for (final controller in [_minPrice, _maxPrice, _minArea, _maxArea]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _reset() {
    _formKey.currentState!.reset();
    setState(() => _setFilters(emptySearchFilters));
  }

  void _apply() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop<SearchFilters>(context, (
      purpose: _purpose,
      propertyTypeId: _propertyTypeId,
      country: _country,
      state: _state,
      city: _city,
      minPrice: SearchQueryMapper.parseNonNegative(_minPrice.text),
      maxPrice: SearchQueryMapper.parseNonNegative(_maxPrice.text),
      minArea: SearchQueryMapper.parseNonNegative(_minArea.text),
      maxArea: SearchQueryMapper.parseNonNegative(_maxArea.text),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      top: false,
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
        ),
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s24,
          0,
          AppSpacing.s24,
          AppSpacing.v16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.filtersTitle,
                  style: AppTextStyles.cairoFont16BlueBoldW700(),
                ),
                TextButton(onPressed: _reset, child: Text(l10n.reset)),
              ],
            ),
            Flexible(child: SingleChildScrollView(child: _form(l10n))),
            SizedBox(height: AppSpacing.v8),
            CustomPrimaryButton(
              text: l10n.showResults,
              backgroundColor: AppColors.normalGold,
              textColor: Colors.white,
              borderRadius: 12,
              onPressed: _apply,
            ),
          ],
        ),
      ),
    );
  }

  Widget _form(AppLocalizations l10n) {
    return Form(
      key: _formKey,
      child: Column(
        spacing: AppSpacing.v16,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSelectableChips<String?>(
            label: l10n.propertyPurpose,
            options: const [null, 'Sale', 'Rent'],
            selected: _purpose,
            columns: 3,
            unselectedColor: AppColors.lightGrey,
            labelOf: (value) => switch (value) {
              'Sale' => l10n.forSale,
              'Rent' => l10n.forRent,
              _ => l10n.all,
            },
            onSelected: (value) => setState(() => _purpose = value),
          ),
          FilterPropertyTypeSection(
            selectedId: _propertyTypeId,
            onChanged: (value) => setState(() => _propertyTypeId = value),
          ),
          FilterLocationSection(
            country: _country,
            stateValue: _state,
            city: _city,
            onCountryChanged: (value) => setState(() => _country = value),
            onStateChanged: (value) => setState(() => _state = value),
            onCityChanged: (value) => setState(() => _city = value),
          ),
          _rangeRow(l10n, isPrice: true),
          _rangeRow(l10n, isPrice: false),
        ],
      ),
    );
  }

  Widget _rangeRow(AppLocalizations l10n, {required bool isPrice}) {
    final minCtrl = isPrice ? _minPrice : _minArea;
    final maxCtrl = isPrice ? _maxPrice : _maxArea;
    String? errorMsg(FilterBoundError? error, bool isMin) => switch (error) {
      null => null,
      FilterBoundError.exceedsMax =>
        isPrice
            ? l10n.minimumPriceExceedsMaximum
            : l10n.minimumAreaExceedsMaximum,
      FilterBoundError.invalid when isPrice =>
        isMin ? l10n.invalidMinimumPrice : l10n.invalidMaximumPrice,
      FilterBoundError.invalid =>
        isMin ? l10n.invalidMinimumArea : l10n.invalidMaximumArea,
    };

    Widget field({required bool isMin}) => TextFormField(
      controller: isMin ? minCtrl : maxCtrl,
      keyboardType: TextInputType.number,
      inputFormatters: isPrice
          ? [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9,]')),
              _priceFormatter,
            ]
          : [FilteringTextInputFormatter.digitsOnly],
      validator: (v) => errorMsg(
        SearchQueryMapper.validateBound(v, maxRaw: isMin ? maxCtrl.text : null),
        isMin,
      ),
      style: AppTextStyles.cairoFont14PrimaryRegularW400(height: 1.4),
      decoration: InputDecoration(
        hintText: isMin ? l10n.minimumPrice : l10n.maximumPrice,
        hintStyle: AppTextStyles.cairoFont14SecondaryMediumW500(fontSize: 12),
        errorMaxLines: 2,
        filled: true,
        fillColor: AppColors.lightGrey,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.redColor),
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isPrice ? l10n.priceRange : l10n.areaRangeSqm,
          style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(),
        ),
        SizedBox(height: AppSpacing.v8),
        Row(
          spacing: AppSpacing.s12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: field(isMin: true)),
            Expanded(child: field(isMin: false)),
          ],
        ),
      ],
    );
  }
}
