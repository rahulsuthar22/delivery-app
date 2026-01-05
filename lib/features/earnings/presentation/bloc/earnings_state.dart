import 'package:equatable/equatable.dart';
import '../../domain/entities/earnings_summary.dart';

abstract class EarningsEvent extends Equatable {
  const EarningsEvent();
  @override
  List<Object?> get props => [];
}

class FetchEarningsSummary extends EarningsEvent {}

// --- State ---

enum EarningsStatus { initial, loading, success, failure }

class EarningsState extends Equatable {
  final EarningsStatus status;
  final EarningsSummary? summary;
  final String? errorMessage;

  const EarningsState({
    this.status = EarningsStatus.initial,
    this.summary,
    this.errorMessage,
  });

  EarningsState copyWith({
    EarningsStatus? status,
    EarningsSummary? summary,
    String? errorMessage,
  }) {
    return EarningsState(
      status: status ?? this.status,
      summary: summary ?? this.summary,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, summary, errorMessage];
}
