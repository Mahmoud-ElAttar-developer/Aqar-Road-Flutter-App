import 'contact_info_model.dart';
import 'faq_model.dart';

class HelpSupportResponseModel {
  final ContactInfoModel contact;
  final List<FaqModel> faqs;

  const HelpSupportResponseModel({required this.contact, required this.faqs});

  factory HelpSupportResponseModel.fromJson(Map<String, dynamic> json) {
    return HelpSupportResponseModel(
      contact: ContactInfoModel.fromJson(json['contact']),
      faqs: (json['faqs'] as List).map((e) => FaqModel.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'contact': contact.toJson(),
    'faqs': faqs.map((e) => e.toJson()).toList(),
  };
}
