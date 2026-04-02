class ServiceModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final int duration;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String category;
  final List<String> features;
  final bool isTrending;

  ServiceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.category,
    required this.features,
    this.isTrending = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'duration': duration,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'category': category,
      'features': features,
      'isTrending': isTrending,
    };
  }

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      duration: json['duration'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      category: json['category'] ?? '',
      features: List<String>.from(json['features'] ?? []),
      isTrending: json['isTrending'] ?? false,
    );
  }
}