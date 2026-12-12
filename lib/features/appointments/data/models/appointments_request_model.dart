class AppointmentsRequestModel {
  final DateTime month;
  final DateTime? selectedDate;
  final int page;
  final int limit;

  const AppointmentsRequestModel({
    required this.month,
    this.selectedDate,
    this.page = 1,
    this.limit = 20,
  });

  Map<String, dynamic> toJson() => {
    'month': '${month.year}-${month.month.toString().padLeft(2, '0')}',
    if (selectedDate != null)
      'date': selectedDate!.toIso8601String().split('T').first,
    'page': page,
    'limit': limit,
  };
}
