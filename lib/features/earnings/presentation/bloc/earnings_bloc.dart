import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/earnings_repository.dart';
import 'earnings_state.dart';

export 'earnings_state.dart';

class EarningsBloc extends Bloc<EarningsEvent, EarningsState> {
  final EarningsRepository _earningsRepository;

  EarningsBloc({required EarningsRepository earningsRepository})
    : _earningsRepository = earningsRepository,
      super(const EarningsState()) {
    on<FetchEarningsSummary>(_onFetchEarningsSummary);
  }

  Future<void> _onFetchEarningsSummary(
    FetchEarningsSummary event,
    Emitter<EarningsState> emit,
  ) async {
    emit(state.copyWith(status: EarningsStatus.loading));
    final result = await _earningsRepository.getEarningsSummary();
    result.fold(
      (error) => emit(
        state.copyWith(status: EarningsStatus.failure, errorMessage: error),
      ),
      (summary) => emit(
        state.copyWith(status: EarningsStatus.success, summary: summary),
      ),
    );
  }
}
