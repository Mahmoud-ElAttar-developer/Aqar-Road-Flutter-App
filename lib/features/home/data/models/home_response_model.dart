import 'property_card_model.dart';

class HomeResponseModel {
  final String? userAvatarUrl;
  final int unreadNotificationsCount;
  final int unreadMessagesCount;
  final List<PropertyCardModel> featuredProperties;

  const HomeResponseModel({
    required this.userAvatarUrl,
    required this.unreadNotificationsCount,
    required this.unreadMessagesCount,
    required this.featuredProperties,
  });

  factory HomeResponseModel.fromJson(Map<String, dynamic> json) {
    return HomeResponseModel(
      userAvatarUrl: json['user_avatar_url'],
      unreadNotificationsCount: json['unread_notifications_count'],
      unreadMessagesCount: json['unread_messages_count'],
      featuredProperties: (json['featured_properties'] as List)
          .map((e) => PropertyCardModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'user_avatar_url': userAvatarUrl,
    'unread_notifications_count': unreadNotificationsCount,
    'unread_messages_count': unreadMessagesCount,
    'featured_properties': featuredProperties.map((e) => e.toJson()).toList(),
  };
}
