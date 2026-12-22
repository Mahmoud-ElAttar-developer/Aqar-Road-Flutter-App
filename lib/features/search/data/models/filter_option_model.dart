class FilterOptionModel {
  final String id;
  final String name;

  const FilterOptionModel({
    required this.id,
    required this.name,
  });

  factory FilterOptionModel.fromJson(Map<String, dynamic> json) {
    return FilterOptionModel(
      id: json['id'].toString(),
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is FilterOptionModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}