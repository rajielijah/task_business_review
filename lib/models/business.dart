class Business {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String website;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final List<String> categories;
  final double latitude;
  final double longitude;
  final String googlePlaceId;

  const Business({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.website,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.categories,
    required this.latitude,
    required this.longitude,
    required this.googlePlaceId,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      website: json['website'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
      categories: List<String>.from(json['categories'] ?? []),
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      googlePlaceId: json['googlePlaceId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'phone': phone,
      'website': website,
      'rating': rating,
      'reviewCount': reviewCount,
      'imageUrl': imageUrl,
      'categories': categories,
      'latitude': latitude,
      'longitude': longitude,
      'googlePlaceId': googlePlaceId,
    };
  }

  Business copyWith({
    String? id,
    String? name,
    String? address,
    String? phone,
    String? website,
    double? rating,
    int? reviewCount,
    String? imageUrl,
    List<String>? categories,
    double? latitude,
    double? longitude,
    String? googlePlaceId,
  }) {
    return Business(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      imageUrl: imageUrl ?? this.imageUrl,
      categories: categories ?? this.categories,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      googlePlaceId: googlePlaceId ?? this.googlePlaceId,
    );
  }
}
