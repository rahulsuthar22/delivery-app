import 'package:dartz/dartz.dart';
import 'package:odoo_delivery_app/features/orders/domain/entities/delivery_order.dart';

abstract class OrdersRepository {
  Stream<List<DeliveryOrder>> getAvailableOrders();
  Stream<DeliveryOrder?> getActiveOrder();
  Future<Either<String, void>> acceptOrder(String orderId);
  Future<Either<String, void>> rejectOrder(String orderId);
  Future<Either<String, void>> updateOrderStatus(
    String orderId,
    OrderStatus status,
  );
}
