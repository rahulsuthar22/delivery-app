import 'package:equatable/equatable.dart';

class Offer extends Equatable {
  final String id;
  final String title;
  final String description;
  final String code;
  final DateTime expiryDate;
  final String type; // 'discount', 'incentive', 'partnership'
  final String? imageUrl;

  const Offer({
    required this.id,
    required this.title,
    required this.description,
    required this.code,
    required this.expiryDate,
    required this.type,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    code,
    expiryDate,
    type,
    imageUrl,
  ];
}
