import 'package:equatable/equatable.dart';
import '../../domain/entities/gig.dart';

abstract class GigsEvent extends Equatable {
  const GigsEvent();
  @override
  List<Object?> get props => [];
}

class FetchAvailableGigs extends GigsEvent {
  final DateTime date;
  const FetchAvailableGigs(this.date);
  @override
  List<Object?> get props => [date];
}

class FetchBookedGigs extends GigsEvent {}

class BookGigEvent extends GigsEvent {
  final String gigId;
  const BookGigEvent(this.gigId);
  @override
  List<Object?> get props => [gigId];
}

class CancelGigEvent extends GigsEvent {
  final String gigId;
  const CancelGigEvent(this.gigId);
  @override
  List<Object?> get props => [gigId];
}

class SelectZoneEvent extends GigsEvent {
  final String? zone;
  const SelectZoneEvent(this.zone);
  @override
  List<Object?> get props => [zone];
}

// --- State ---

enum GigsStatus { initial, loading, success, failure }

class GigsState extends Equatable {
  final GigsStatus status;
  final List<Gig> availableGigs;
  final List<Gig> bookedGigs;
  final DateTime selectedDate;
  final String? selectedZone;
  final List<String> uniqueZones;
  final String? errorMessage;

  const GigsState({
    this.status = GigsStatus.initial,
    this.availableGigs = const [],
    this.bookedGigs = const [],
    required this.selectedDate,
    this.selectedZone,
    this.uniqueZones = const [],
    this.errorMessage,
  });

  GigsState copyWith({
    GigsStatus? status,
    List<Gig>? availableGigs,
    List<Gig>? bookedGigs,
    DateTime? selectedDate,
    String? selectedZone,
    List<String>? uniqueZones,
    String? errorMessage,
  }) {
    return GigsState(
      status: status ?? this.status,
      availableGigs: availableGigs ?? this.availableGigs,
      bookedGigs: bookedGigs ?? this.bookedGigs,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedZone: selectedZone, // Allow null to reset filter
      uniqueZones: uniqueZones ?? this.uniqueZones,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  // Helper to get filtered gigs
  List<Gig> get filteredAvailableGigs {
    if (selectedZone == null) return availableGigs;
    return availableGigs.where((g) => g.zoneName == selectedZone).toList();
  }

  @override
  List<Object?> get props => [
    status,
    availableGigs,
    bookedGigs,
    selectedDate,
    selectedZone,
    uniqueZones,
    errorMessage,
  ];
}
