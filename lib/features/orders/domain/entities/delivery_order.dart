import 'package:equatable/equatable.dart';

enum OrderStatus { available, assigned, picked, delivered, cancelled }

class MapLocation extends Equatable {
  final double latitude;
  final double longitude;
  final String address;

  const MapLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  @override
  List<Object?> get props => [latitude, longitude, address];
}

class DeliveryOrder extends Equatable {
  final String id;
  final String orderNumber;
  final String restaurantName;
  final MapLocation pickupLocation;
  final MapLocation dropLocation;
  final double amount;
  final double distance;
  final double estimatedTime; // in minutes
  final OrderStatus status;
  final DateTime createdAt;

  const DeliveryOrder({
    required this.id,
    required this.orderNumber,
    required this.restaurantName,
    required this.pickupLocation,
    required this.dropLocation,
    required this.amount,
    required this.distance,
    required this.estimatedTime,
    this.status = OrderStatus.available,
    required this.createdAt,
  });

  DeliveryOrder copyWith({
    String? id,
    String? orderNumber,
    String? restaurantName,
    MapLocation? pickupLocation,
    MapLocation? dropLocation,
    double? amount,
    double? distance,
    double? estimatedTime,
    OrderStatus? status,
    DateTime? createdAt,
  }) {
    return DeliveryOrder(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      restaurantName: restaurantName ?? this.restaurantName,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropLocation: dropLocation ?? this.dropLocation,
      amount: amount ?? this.amount,
      distance: distance ?? this.distance,
      estimatedTime: estimatedTime ?? this.estimatedTime,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    orderNumber,
    restaurantName,
    pickupLocation,
    dropLocation,
    amount,
    distance,
    estimatedTime,
    status,
    createdAt,
  ];
}
