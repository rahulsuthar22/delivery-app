import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/offers_repository.dart';
import 'offers_state.dart';

export 'offers_state.dart';

class OffersBloc extends Bloc<OffersEvent, OffersState> {
  final OffersRepository _offersRepository;

  OffersBloc({required OffersRepository offersRepository})
    : _offersRepository = offersRepository,
      super(const OffersState()) {
    on<FetchOffers>(_onFetchOffers);
  }

  Future<void> _onFetchOffers(
    FetchOffers event,
    Emitter<OffersState> emit,
  ) async {
    emit(state.copyWith(status: OffersStatus.loading));
    final result = await _offersRepository.getActiveOffers();
    result.fold(
      (error) => emit(
        state.copyWith(status: OffersStatus.failure, errorMessage: error),
      ),
      (offers) =>
          emit(state.copyWith(status: OffersStatus.success, offers: offers)),
    );
  }
}
