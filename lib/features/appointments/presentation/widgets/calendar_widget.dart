import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_font_family.dart';
import 'package:real_estate_app/core/theme/app_font_weight.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class CalendarWidget extends StatefulWidget {
  const CalendarWidget({
    super.key,
    this.initialDate,
    this.onDateSelected,
    this.enabledDates,
    this.disablePastDates = false,
  });

  final DateTime? initialDate;
  final ValueChanged<DateTime?>? onDateSelected;
  final Set<DateTime>? enabledDates;

  final bool disablePastDates;

  @override
  CalendarWidgetState createState() => CalendarWidgetState();
}

class CalendarWidgetState extends State<CalendarWidget> {
  DateTime? _selectedDate;
  late DateTime _displayedMonth;

  List<String> get _months {
    final l10n = AppLocalizations.of(context)!;

    return [
      l10n.january,
      l10n.february,
      l10n.march,
      l10n.april,
      l10n.may,
      l10n.june,
      l10n.july,
      l10n.august,
      l10n.september,
      l10n.octoberMonth,
      l10n.november,
      l10n.december,
    ];
  }

  List<String> get _weekDays {
    final l10n = AppLocalizations.of(context)!;

    return [
      l10n.sundayShort,
      l10n.mondayShort,
      l10n.tuesdayShort,
      l10n.wednesdayShort,
      l10n.thursdayShort,
      l10n.fridayShort,
      l10n.saturdayShort,
    ];
  }

  @override
  void initState() {
    super.initState();

    _selectedDate = widget.initialDate == null
        ? null
        : _dateOnly(widget.initialDate!);

    final initialMonth = widget.initialDate ?? DateTime.now();

    _displayedMonth = DateTime(initialMonth.year, initialMonth.month);
  }

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  bool _isPast(DateTime date) {
    if (!widget.disablePastDates) return false;

    return date.isBefore(_dateOnly(DateTime.now()));
  }

  bool get _canGoToPreviousMonth {
    if (!widget.disablePastDates) return true;

    final now = DateTime.now();

    return _displayedMonth.isAfter(DateTime(now.year, now.month));
  }

  bool _isSelected(DateTime date) {
    return _selectedDate != null &&
        date.year == _selectedDate!.year &&
        date.month == _selectedDate!.month &&
        date.day == _selectedDate!.day;
  }

  void _changeMonth(int amount) {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month + amount,
      );
    });
  }

  void _selectDate(DateTime date) {
    setState(() {
      _selectedDate = date;
    });

    widget.onDateSelected?.call(date);
  }

  void clearSelection() {
    setState(() {
      _selectedDate = null;
    });

    widget.onDateSelected?.call(null);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 356.h,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xffffffff),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            _buildMonthHeader(),
            SizedBox(height: 8.h),
            _buildWeekDays(),
            SizedBox(height: 4.h),
            Expanded(child: _buildCalendarGrid()),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthHeader() {
    return SizedBox(
      height: 36.h,
      child: Row(
        children: [
          _buildNavigationButton(
            icon: Icons.chevron_left_rounded,
            onPressed: _canGoToPreviousMonth ? () => _changeMonth(-1) : null,
          ),
          Expanded(
            child: Text(
              '${_months[_displayedMonth.month - 1]} ${_displayedMonth.year}',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.cairoFont16BlueBoldW700(),
            ),
          ),
          _buildNavigationButton(
            icon: Icons.chevron_right_rounded,
            onPressed: () => _changeMonth(1),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: 32.w,
      height: 32.h,
      child: Material(
        color: const Color(0xffeaecef),
        shape: const CircleBorder(),
        child: IconButton(
          onPressed: onPressed,
          padding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact,
          icon: Icon(
            icon,
            size: 24.sp,
            color: onPressed == null
                ? AppColors.darkBlueHover.withValues(alpha: 0.3)
                : AppColors.darkBlueHover,
          ),
        ),
      ),
    );
  }

  Widget _buildWeekDays() {
    return SizedBox(
      height: 28.h,
      child: Row(
        children: _weekDays.map((day) {
          return Expanded(
            child: Center(
              child: Text(
                day,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: AppFontWeight.bold,
                  fontFamily: AppFontFamily.cairoBold,
                  color: const Color(0xff6b7280),
                  height: 16 / 12,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDayOfMonth = DateTime(
      _displayedMonth.year,
      _displayedMonth.month,
      1,
    );

    final startingWeekday = firstDayOfMonth.weekday % 7;

    final daysInMonth = DateTime(
      _displayedMonth.year,
      _displayedMonth.month + 1,
      0,
    ).day;

    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 42,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1.12,
      ),
      itemBuilder: (context, index) {
        final dayNumber = index - startingWeekday + 1;

        if (dayNumber < 1 || dayNumber > daysInMonth) {
          return const SizedBox.shrink();
        }

        final date = DateTime(
          _displayedMonth.year,
          _displayedMonth.month,
          dayNumber,
        );

        return _buildDayCell(date);
      },
    );
  }

  Widget _buildDayCell(DateTime date) {
    final isSelected = _isSelected(date);
    final isPast = _isPast(date);
    final hasAppointment =
        widget.enabledDates?.contains(DateUtils.dateOnly(date)) ?? false;
    final isEnabled = widget.enabledDates != null ? hasAppointment : !isPast;

    return Center(
      child: InkWell(
        onTap: isEnabled ? () => _selectDate(date) : null,
        borderRadius: BorderRadius.circular(30.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30.w,
              height: 30.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.normalGold
                    : hasAppointment
                    ? AppColors.lightGold
                    : Colors.transparent,
                shape: BoxShape.circle,
                border: hasAppointment && !isSelected
                    ? Border.all(
                        color: AppColors.normalGold.withValues(alpha: 0.6),
                        width: 0.7,
                      )
                    : null,
              ),
              child: Text(
                '${date.day}',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontFamily: AppFontFamily.cairoBold,
                  fontWeight: FontWeight.w700,
                  height: 18 / 12,
                  color: isSelected
                      ? const Color(0xffffffff)
                      : (isPast
                            ? AppColors.darkBlueHover.withValues(alpha: 0.3)
                            : AppColors.darkBlueHover),
                ),
              ),
            ),
            if (hasAppointment)
              Container(
                width: 5.w,
                height: 5.h,
                decoration: BoxDecoration(
                  color: AppColors.darkGold,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
