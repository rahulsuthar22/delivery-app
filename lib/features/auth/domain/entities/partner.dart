import 'package:equatable/equatable.dart';

enum PartnerLevel { bronze, silver, gold }

class Partner extends Equatable {
  final String id;
  final String name;
  final String phoneNumber;
  final String? profileImageUrl;
  final double rating;
  final PartnerLevel level;
  final bool isOnline;

  const Partner({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.profileImageUrl,
    this.rating = 0.0,
    this.level = PartnerLevel.bronze,
    this.isOnline = false,
  });

  Partner copyWith({
    String? name,
    String? profileImageUrl,
    double? rating,
    PartnerLevel? level,
    bool? isOnline,
  }) {
    return Partner(
      id: id,
      name: name ?? this.name,
      phoneNumber: phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      rating: rating ?? this.rating,
      level: level ?? this.level,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    phoneNumber,
    profileImageUrl,
    rating,
    level,
    isOnline,
  ];
}
