import 'package:equatable/equatable.dart';
import '../../domain/entities/partner.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class AuthAppStarted extends AuthEvent {}

class AuthPhoneSubmitted extends AuthEvent {
  final String phoneNumber;
  const AuthPhoneSubmitted(this.phoneNumber);
  @override
  List<Object?> get props => [phoneNumber];
}

class AuthOtpSubmitted extends AuthEvent {
  final String phoneNumber;
  final String otp;
  const AuthOtpSubmitted(this.phoneNumber, this.otp);
  @override
  List<Object?> get props => [phoneNumber, otp];
}

class AuthLogoutRequested extends AuthEvent {}

// --- State ---

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
  otpSent,
}

class AuthState extends Equatable {
  final AuthStatus status;
  final Partner? partner;
  final String? errorMessage;
  final String? phoneNumber;

  const AuthState({
    this.status = AuthStatus.initial,
    this.partner,
    this.errorMessage,
    this.phoneNumber,
  });

  factory AuthState.unauthenticated() =>
      const AuthState(status: AuthStatus.unauthenticated);
  factory AuthState.authenticated(Partner partner) =>
      AuthState(status: AuthStatus.authenticated, partner: partner);

  AuthState copyWith({
    AuthStatus? status,
    Partner? partner,
    String? errorMessage,
    String? phoneNumber,
  }) {
    return AuthState(
      status: status ?? this.status,
      partner: partner ?? this.partner,
      errorMessage: errorMessage ?? this.errorMessage,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }

  @override
  List<Object?> get props => [status, partner, errorMessage, phoneNumber];
}
