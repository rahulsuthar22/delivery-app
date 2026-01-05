import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/gigs_repository.dart';
import 'gigs_state.dart';

export 'gigs_state.dart';

class GigsBloc extends Bloc<GigsEvent, GigsState> {
  final GigsRepository _gigsRepository;

  GigsBloc({required GigsRepository gigsRepository})
    : _gigsRepository = gigsRepository,
      super(GigsState(selectedDate: DateTime.now())) {
    on<FetchAvailableGigs>(_onFetchAvailableGigs);
    on<FetchBookedGigs>(_onFetchBookedGigs);
    on<BookGigEvent>(_onBookGig);
    on<CancelGigEvent>(_onCancelGig);
    on<SelectZoneEvent>(_onSelectZone);
  }

  Future<void> _onFetchAvailableGigs(
    FetchAvailableGigs event,
    Emitter<GigsState> emit,
  ) async {
    emit(state.copyWith(status: GigsStatus.loading, selectedDate: event.date));
    final result = await _gigsRepository.getAvailableGigs(event.date);
    result.fold(
      (error) =>
          emit(state.copyWith(status: GigsStatus.failure, errorMessage: error)),
      (gigs) {
        final zones = gigs.map((g) => g.zoneName).toSet().toList();
        emit(
          state.copyWith(
            status: GigsStatus.success,
            availableGigs: gigs,
            uniqueZones: zones,
          ),
        );
      },
    );
  }

  Future<void> _onFetchBookedGigs(
    FetchBookedGigs event,
    Emitter<GigsState> emit,
  ) async {
    emit(state.copyWith(status: GigsStatus.loading));
    final result = await _gigsRepository.getBookedGigs();
    result.fold(
      (error) =>
          emit(state.copyWith(status: GigsStatus.failure, errorMessage: error)),
      (gigs) =>
          emit(state.copyWith(status: GigsStatus.success, bookedGigs: gigs)),
    );
  }

  Future<void> _onBookGig(BookGigEvent event, Emitter<GigsState> emit) async {
    emit(state.copyWith(status: GigsStatus.loading));
    final result = await _gigsRepository.bookGig(event.gigId);
    result.fold(
      (error) =>
          emit(state.copyWith(status: GigsStatus.failure, errorMessage: error)),
      (_) {
        add(FetchAvailableGigs(state.selectedDate));
        add(FetchBookedGigs());
      },
    );
  }

  Future<void> _onCancelGig(
    CancelGigEvent event,
    Emitter<GigsState> emit,
  ) async {
    emit(state.copyWith(status: GigsStatus.loading));
    final result = await _gigsRepository.cancelGig(event.gigId);
    result.fold(
      (error) =>
          emit(state.copyWith(status: GigsStatus.failure, errorMessage: error)),
      (_) {
        add(FetchAvailableGigs(state.selectedDate));
        add(FetchBookedGigs());
      },
    );
  }

  void _onSelectZone(SelectZoneEvent event, Emitter<GigsState> emit) {
    emit(state.copyWith(selectedZone: event.zone));
  }
}
