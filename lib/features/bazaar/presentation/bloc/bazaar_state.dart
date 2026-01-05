import 'package:equatable/equatable.dart';
import '../../domain/entities/bazaar_product.dart';

abstract class BazaarEvent extends Equatable {
  const BazaarEvent();
  @override
  List<Object?> get props => [];
}

class FetchBazaarProducts extends BazaarEvent {}

// --- State ---

enum BazaarStatus { initial, loading, success, failure }

class BazaarState extends Equatable {
  final BazaarStatus status;
  final List<BazaarProduct> products;
  final String? errorMessage;

  const BazaarState({
    this.status = BazaarStatus.initial,
    this.products = const [],
    this.errorMessage,
  });

  BazaarState copyWith({
    BazaarStatus? status,
    List<BazaarProduct>? products,
    String? errorMessage,
  }) {
    return BazaarState(
      status: status ?? this.status,
      products: products ?? this.products,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, products, errorMessage];
}
