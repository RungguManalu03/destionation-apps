import 'package:equatable/equatable.dart';

class DestinationModel extends Equatable {
  final int id;
  final String name;
  final String location;
  final String description;
  final double price;
  final double rating;
  final String imageUrl;
  final List<String> features;

  const DestinationModel({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.features,
  });

  factory DestinationModel.fromJson(Map<String, dynamic> json) {
    return DestinationModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      imageUrl: json['image_url'] ?? '',
      features: json['features'] != null
          ? List<String>.from(json['features'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'description': description,
      'price': price,
      'rating': rating,
      'image_url': imageUrl,
      'features': features,
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    location,
    description,
    price,
    rating,
    imageUrl,
    features,
  ];
}
