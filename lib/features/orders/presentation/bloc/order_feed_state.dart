import 'package:equatable/equatable.dart';
import 'package:odoo_delivery_app/features/orders/domain/entities/delivery_order.dart';

abstract class OrderFeedEvent extends Equatable {
  const OrderFeedEvent();
  @override
  List<Object?> get props => [];
}

class WatchOrderFeed extends OrderFeedEvent {}

class OrdersUpdated extends OrderFeedEvent {
  final List<DeliveryOrder> orders;
  const OrdersUpdated(this.orders);
  @override
  List<Object?> get props => [orders];
}

class ActiveOrderUpdated extends OrderFeedEvent {
  final DeliveryOrder? activeOrder;
  const ActiveOrderUpdated(this.activeOrder);
  @override
  List<Object?> get props => [activeOrder];
}

class AcceptOrder extends OrderFeedEvent {
  final String orderId;
  const AcceptOrder(this.orderId);
  @override
  List<Object?> get props => [orderId];
}

class RejectOrder extends OrderFeedEvent {
  final String orderId;
  const RejectOrder(this.orderId);
  @override
  List<Object?> get props => [orderId];
}

class UpdateOrderStatus extends OrderFeedEvent {
  final String orderId;
  final OrderStatus status;
  const UpdateOrderStatus(this.orderId, this.status);
  @override
  List<Object?> get props => [orderId, status];
}

// --- State ---

enum OrderFeedStatus { initial, loading, success, failure }

class OrderFeedState extends Equatable {
  final OrderFeedStatus status;
  final List<DeliveryOrder> orders;
  final DeliveryOrder? activeOrder;
  final String? errorMessage;
  final String? processingOrderId;

  const OrderFeedState({
    this.status = OrderFeedStatus.initial,
    this.orders = const [],
    this.activeOrder,
    this.errorMessage,
    this.processingOrderId,
  });

  OrderFeedState copyWith({
    OrderFeedStatus? status,
    List<DeliveryOrder>? orders,
    DeliveryOrder? activeOrder,
    String? errorMessage,
    String? processingOrderId,
    bool clearProcessing = false,
    bool clearActiveOrder = false,
  }) {
    return OrderFeedState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      activeOrder: clearActiveOrder ? null : (activeOrder ?? this.activeOrder),
      errorMessage: errorMessage ?? this.errorMessage,
      processingOrderId: clearProcessing
          ? null
          : (processingOrderId ?? this.processingOrderId),
    );
  }

  @override
  List<Object?> get props => [
    status,
    orders,
    activeOrder,
    errorMessage,
    processingOrderId,
  ];
}
