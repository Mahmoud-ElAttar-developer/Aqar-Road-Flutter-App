class MyPropertiesRequestModel {
  final int page;
  final int limit;

  const MyPropertiesRequestModel({this.page = 1, this.limit = 20});

  Map<String, dynamic> toJson() => {'page': page, 'limit': limit};
}
