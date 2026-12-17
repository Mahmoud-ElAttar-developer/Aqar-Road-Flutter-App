class PropertyDetailsModel {
  final String id;
  final String title;
  final String description;
  final String propertyTypeName;
  final String purpose;
  final double price;
  final String currency;
  final String? rentPeriod;
  final double areaSize;
  final String areaUnit;
  final int? bedrooms;
  final int? bathrooms;
  final int? garages;
  final double? rating;
  final String address;
  final double? latitude;
  final double? longitude;
  final List<String> images;
  final bool isFavorited;
  final String? ownerName;
  final String? ownerAvatarUrl;
  final String? ownerRole;
  final DateTime? ownerMemberSince;
  final String? ownerPhone;
  final String? ownerWhatsapp;

  const PropertyDetailsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.propertyTypeName,
    required this.purpose,
    required this.price,
    required this.currency,
    required this.rentPeriod,
    required this.areaSize,
    required this.areaUnit,
    required this.bedrooms,
    required this.bathrooms,
    required this.garages,
    required this.rating,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.images,
    required this.isFavorited,
    required this.ownerName,
    required this.ownerAvatarUrl,
    required this.ownerRole,
    required this.ownerMemberSince,
    required this.ownerPhone,
    required this.ownerWhatsapp,
  });

  factory PropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    final classification =
        json['classification'] as Map<String, dynamic>? ?? const {};
    final pricing = json['pricing'] as Map<String, dynamic>? ?? const {};
    final location = json['location'] as Map<String, dynamic>? ?? const {};
    final owner = json['owner'] is Map
        ? Map<String, dynamic>.from(json['owner'] as Map)
        : const <String, dynamic>{};

    final media =
        (json['media'] as List? ?? const [])
            .map((e) => Map<String, dynamic>.from(e as Map))
            .where(
              (m) =>
                  !(m['type']?.toString().toLowerCase().contains('video') ??
                      false),
            )
            .toList()
          ..sort((a, b) {
            final aPrimary = a['isPrimary'] == true ? 0 : 1;
            final bPrimary = b['isPrimary'] == true ? 0 : 1;
            if (aPrimary != bPrimary) return aPrimary.compareTo(bPrimary);
            return ((a['sortOrder'] as num?) ?? 0).compareTo(
              (b['sortOrder'] as num?) ?? 0,
            );
          });

    final rentPeriod = pricing['rentPeriod']?.toString();

    return PropertyDetailsModel(
      id: json['id'].toString(),
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      propertyTypeName: classification['propertyTypeName']?.toString() ?? '',
      purpose: classification['purpose']?.toString() ?? '',
      price: (pricing['price'] as num?)?.toDouble() ?? 0,
      currency: pricing['currency']?.toString() ?? '',
      rentPeriod: (rentPeriod == null || rentPeriod.isEmpty)
          ? null
          : rentPeriod,
      areaSize: (json['areaSize'] as num?)?.toDouble() ?? 0,
      areaUnit: json['areaUnit']?.toString() ?? '',
      bedrooms: (json['bedroomsCount'] as num?)?.toInt(),
      bathrooms: (json['bathroomsCount'] as num?)?.toInt(),
      garages: (json['garagesCount'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toDouble(),
      address: [
        location['address'],
        location['city'],
        location['state'],
      ].where((e) => e != null && e.toString().trim().isNotEmpty).join(' - '),
      latitude: (location['latitude'] as num?)?.toDouble(),
      longitude: (location['longitude'] as num?)?.toDouble(),
      images: media.map((m) => m['url'].toString()).toList(),
      isFavorited: json['isFavorited'] == true,
      ownerName: owner['name']?.toString(),
      ownerAvatarUrl: owner['avatarUrl']?.toString(),
      ownerRole: owner['role']?.toString(),
      ownerMemberSince: DateTime.tryParse(
        owner['memberSince']?.toString() ?? '',
      ),
      ownerPhone: owner['phone']?.toString(),
      ownerWhatsapp: owner['whatsappNumber']?.toString(),
    );
  }
}
