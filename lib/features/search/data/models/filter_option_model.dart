class FilterOptionModel {
  final String id;
  final String name;

  const FilterOptionModel({required this.id, required this.name});

  factory FilterOptionModel.fromJson(Map<String, dynamic> json) {
    return FilterOptionModel(id: json['id'].toString(), name: json['name']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}