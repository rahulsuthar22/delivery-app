import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:odoo_delivery_app/features/orders/domain/entities/delivery_order.dart';
import 'package:odoo_delivery_app/features/orders/domain/repositories/orders_repository.dart';

class MockOrdersRepositoryImpl implements OrdersRepository {
  final StreamController<List<DeliveryOrder>> _ordersController =
      StreamController<List<DeliveryOrder>>.broadcast();
  final StreamController<DeliveryOrder?> _activeOrderController =
      StreamController<DeliveryOrder?>.broadcast();

  List<DeliveryOrder> _mockOrders = [];
  DeliveryOrder? _activeOrder;

  MockOrdersRepositoryImpl() {
    _initMockOrders();
    // Simulate new orders coming in every 30 seconds
    Timer.periodic(const Duration(seconds: 30), (timer) {
      _addNewMockOrder();
    });
  }

  void _initMockOrders() {
    _mockOrders = [
      DeliveryOrder(
        id: '1',
        orderNumber: '#ORD-9821',
        restaurantName: 'Burger King - Indiranagar',
        pickupLocation: const MapLocation(
          latitude: 12.9716,
          longitude: 77.6412,
          address: 'Indiranagar 12th Main',
        ),
        dropLocation: const MapLocation(
          latitude: 12.9782,
          longitude: 77.6435,
          address: 'Domlur Stage 2',
        ),
        amount: 45.0,
        distance: 2.4,
        estimatedTime: 18.0,
        createdAt: DateTime.now(),
      ),
      DeliveryOrder(
        id: '2',
        orderNumber: '#ORD-7712',
        restaurantName: 'Truffles - Koramangala',
        pickupLocation: const MapLocation(
          latitude: 12.9352,
          longitude: 77.6245,
          address: 'Koramangala 4th Block',
        ),
        dropLocation: const MapLocation(
          latitude: 12.9272,
          longitude: 77.6212,
          address: 'HSR Layout Sector 1',
        ),
        amount: 65.0,
        distance: 4.8,
        estimatedTime: 32.0,
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    ];
    _ordersController.add(_mockOrders);
    _activeOrderController.add(null);
  }

  void _addNewMockOrder() {
    final newOrder = DeliveryOrder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      orderNumber: '#ORD-${1000 + _mockOrders.length}',
      restaurantName: 'Starbucks - CBD',
      pickupLocation: const MapLocation(
        latitude: 12.9716,
        longitude: 77.5946,
        address: 'Vittal Mallya Road',
      ),
      dropLocation: const MapLocation(
        latitude: 12.9812,
        longitude: 77.5966,
        address: 'Cunningham Road',
      ),
      amount: 55.0,
      distance: 3.1,
      estimatedTime: 22.0,
      createdAt: DateTime.now(),
    );
    _mockOrders = [newOrder, ..._mockOrders];
    _ordersController.add(_mockOrders);
  }

  @override
  Stream<List<DeliveryOrder>> getAvailableOrders() {
    return _ordersController.stream;
  }

  @override
  Stream<DeliveryOrder?> getActiveOrder() {
    return _activeOrderController.stream;
  }

  @override
  Future<Either<String, void>> acceptOrder(String orderId) async {
    await Future.delayed(const Duration(seconds: 1));
    final orderIndex = _mockOrders.indexWhere((o) => o.id == orderId);
    if (orderIndex != -1) {
      _activeOrder = _mockOrders[orderIndex].copyWith(
        status: OrderStatus.assigned,
      );
      _mockOrders.removeAt(orderIndex);
      _ordersController.add(_mockOrders);
      _activeOrderController.add(_activeOrder);
      return const Right(null);
    }
    return const Left('Order no longer available');
  }

  @override
  Future<Either<String, void>> rejectOrder(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _mockOrders.removeWhere((o) => o.id == orderId);
    _ordersController.add(_mockOrders);
    return const Right(null);
  }

  @override
  Future<Either<String, void>> updateOrderStatus(
    String orderId,
    OrderStatus status,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    if (_activeOrder != null && _activeOrder!.id == orderId) {
      if (status == OrderStatus.delivered || status == OrderStatus.cancelled) {
        _activeOrder = null;
      } else {
        _activeOrder = _activeOrder!.copyWith(status: status);
      }
      _activeOrderController.add(_activeOrder);
      return const Right(null);
    }
    return const Left('Active order not found');
  }
}
