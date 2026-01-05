import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart'; // I will split this into files later or just use one for now

export 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState()) {
    on<HomeToggleOnlineStatus>(_onToggleOnlineStatus);
    on<HomeLocationChanged>(_onLocationChanged);
    on<HomeFetchHotspots>(_onFetchHotspots);
  }

  void _onToggleOnlineStatus(
    HomeToggleOnlineStatus event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(isOnline: !state.isOnline));
  }

  void _onLocationChanged(HomeLocationChanged event, Emitter<HomeState> emit) {
    emit(state.copyWith(latitude: event.latitude, longitude: event.longitude));
  }

  void _onFetchHotspots(
    HomeFetchHotspots event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    emit(state.copyWith(status: HomeStatus.success, hotspots: []));
  }
}
