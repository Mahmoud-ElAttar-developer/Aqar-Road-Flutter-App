import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyTypeOption extends FilterOptionModel {
  const EditPropertyTypeOption({
    required super.id,
    required super.name,
    this.isResidential,
  });

  factory EditPropertyTypeOption.fromJson(Map<String, dynamic> json) {
    return EditPropertyTypeOption(
      id: json['id'].toString(),
      name: (json['name'] ?? '').toString(),
      isResidential: json['isResidential'] is bool
          ? json['isResidential'] as bool
          : null,
    );
  }

  final bool? isResidential;
}
