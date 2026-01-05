import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/bazaar_repository.dart';
import 'bazaar_state.dart';

export 'bazaar_state.dart';

class BazaarBloc extends Bloc<BazaarEvent, BazaarState> {
  final BazaarRepository _bazaarRepository;

  BazaarBloc({required BazaarRepository bazaarRepository})
    : _bazaarRepository = bazaarRepository,
      super(const BazaarState()) {
    on<FetchBazaarProducts>(_onFetchProducts);
  }

  Future<void> _onFetchProducts(
    FetchBazaarProducts event,
    Emitter<BazaarState> emit,
  ) async {
    emit(state.copyWith(status: BazaarStatus.loading));
    final result = await _bazaarRepository.getProducts();
    result.fold(
      (error) => emit(
        state.copyWith(status: BazaarStatus.failure, errorMessage: error),
      ),
      (products) => emit(
        state.copyWith(status: BazaarStatus.success, products: products),
      ),
    );
  }
}
