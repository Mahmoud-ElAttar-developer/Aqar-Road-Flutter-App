class UploadedImageModel {
  final String id;
  final String url;

  const UploadedImageModel({required this.id, required this.url});

  factory UploadedImageModel.fromJson(Map<String, dynamic> json) {
    return UploadedImageModel(id: json['id'].toString(), url: json['url']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'url': url};
}
