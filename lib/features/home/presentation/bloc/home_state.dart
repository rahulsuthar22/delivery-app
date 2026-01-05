import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeToggleOnlineStatus extends HomeEvent {}

class HomeLocationChanged extends HomeEvent {
  final double latitude;
  final double longitude;

  const HomeLocationChanged(this.latitude, this.longitude);

  @override
  List<Object?> get props => [latitude, longitude];
}

class HomeFetchHotspots extends HomeEvent {}

// --- State ---

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final bool isOnline;
  final double? latitude;
  final double? longitude;
  final List<dynamic> hotspots;

  const HomeState({
    this.status = HomeStatus.initial,
    this.isOnline = false,
    this.latitude,
    this.longitude,
    this.hotspots = const [],
  });

  HomeState copyWith({
    HomeStatus? status,
    bool? isOnline,
    double? latitude,
    double? longitude,
    List<dynamic>? hotspots,
  }) {
    return HomeState(
      status: status ?? this.status,
      isOnline: isOnline ?? this.isOnline,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      hotspots: hotspots ?? this.hotspots,
    );
  }

  @override
  List<Object?> get props => [status, isOnline, latitude, longitude, hotspots];
}
