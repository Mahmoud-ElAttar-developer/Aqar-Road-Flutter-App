class LegalSectionModel {
  final String? heading;
  final String content;

  const LegalSectionModel({this.heading, required this.content});

  factory LegalSectionModel.fromJson(Map<String, dynamic> json) {
    return LegalSectionModel(
      heading: json['heading'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() => {'heading': heading, 'content': content};
}

class LegalDocumentModel {
  final List<LegalSectionModel> sections;

  const LegalDocumentModel({required this.sections});

  factory LegalDocumentModel.fromJson(Map<String, dynamic> json) {
    return LegalDocumentModel(
      sections: (json['sections'] as List)
          .map((e) => LegalSectionModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'sections': sections.map((e) => e.toJson()).toList(),
  };
}
