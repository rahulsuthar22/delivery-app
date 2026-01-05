import 'package:equatable/equatable.dart';

class BazaarProduct extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String? imageUrl;
  final String category;

  const BazaarProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    required this.category,
  });

  @override
  List<Object?> get props => [id, name, description, price, imageUrl, category];
}
