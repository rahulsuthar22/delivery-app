import 'package:equatable/equatable.dart';

enum GigStatus { available, booked, completed, cancelled }

class Gig extends Equatable {
  final String id;
  final String zoneName;
  final DateTime startTime;
  final DateTime endTime;
  final double basePay;
  final GigStatus status;
  final String? description;

  const Gig({
    required this.id,
    required this.zoneName,
    required this.startTime,
    required this.endTime,
    required this.basePay,
    this.status = GigStatus.available,
    this.description,
  });

  @override
  List<Object?> get props => [
    id,
    zoneName,
    startTime,
    endTime,
    basePay,
    status,
    description,
  ];
}
