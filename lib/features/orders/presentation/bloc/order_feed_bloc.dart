import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:odoo_delivery_app/features/orders/domain/repositories/orders_repository.dart';
import 'order_feed_state.dart';

export 'order_feed_state.dart';

class OrderFeedBloc extends Bloc<OrderFeedEvent, OrderFeedState> {
  final OrdersRepository _ordersRepository;
  StreamSubscription? _ordersSubscription;
  StreamSubscription? _activeOrderSubscription;

  OrderFeedBloc({required OrdersRepository ordersRepository})
    : _ordersRepository = ordersRepository,
      super(const OrderFeedState()) {
    on<WatchOrderFeed>(_onWatchOrderFeed);
    on<OrdersUpdated>(_onOrdersUpdated);
    on<ActiveOrderUpdated>(_onActiveOrderUpdated);
    on<AcceptOrder>(_onAcceptOrder);
    on<RejectOrder>(_onRejectOrder);
    on<UpdateOrderStatus>(_onUpdateOrderStatus);
  }

  void _onWatchOrderFeed(WatchOrderFeed event, Emitter<OrderFeedState> emit) {
    emit(state.copyWith(status: OrderFeedStatus.loading));

    _ordersSubscription?.cancel();
    _ordersSubscription = _ordersRepository.getAvailableOrders().listen(
      (orders) => add(OrdersUpdated(orders)),
      onError: (error) =>
          add(ActiveOrderUpdated(null)), // Simplified error handling
    );

    _activeOrderSubscription?.cancel();
    _activeOrderSubscription = _ordersRepository.getActiveOrder().listen(
      (order) => add(ActiveOrderUpdated(order)),
    );
  }

  void _onOrdersUpdated(OrdersUpdated event, Emitter<OrderFeedState> emit) {
    emit(state.copyWith(status: OrderFeedStatus.success, orders: event.orders));
  }

  void _onActiveOrderUpdated(
    ActiveOrderUpdated event,
    Emitter<OrderFeedState> emit,
  ) {
    emit(
      state.copyWith(
        activeOrder: event.activeOrder,
        clearActiveOrder: event.activeOrder == null,
      ),
    );
  }

  Future<void> _onAcceptOrder(
    AcceptOrder event,
    Emitter<OrderFeedState> emit,
  ) async {
    emit(state.copyWith(processingOrderId: event.orderId));
    final result = await _ordersRepository.acceptOrder(event.orderId);
    result.fold(
      (error) =>
          emit(state.copyWith(errorMessage: error, clearProcessing: true)),
      (_) => emit(state.copyWith(clearProcessing: true)),
    );
  }

  Future<void> _onRejectOrder(
    RejectOrder event,
    Emitter<OrderFeedState> emit,
  ) async {
    emit(state.copyWith(processingOrderId: event.orderId));
    final result = await _ordersRepository.rejectOrder(event.orderId);
    result.fold(
      (error) =>
          emit(state.copyWith(errorMessage: error, clearProcessing: true)),
      (_) => emit(state.copyWith(clearProcessing: true)),
    );
  }

  Future<void> _onUpdateOrderStatus(
    UpdateOrderStatus event,
    Emitter<OrderFeedState> emit,
  ) async {
    emit(state.copyWith(processingOrderId: event.orderId));
    final result = await _ordersRepository.updateOrderStatus(
      event.orderId,
      event.status,
    );
    result.fold(
      (error) =>
          emit(state.copyWith(errorMessage: error, clearProcessing: true)),
      (_) => emit(state.copyWith(clearProcessing: true)),
    );
  }

  @override
  Future<void> close() {
    _ordersSubscription?.cancel();
    _activeOrderSubscription?.cancel();
    return super.close();
  }
}
