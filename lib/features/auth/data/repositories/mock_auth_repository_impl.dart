import 'package:dartz/dartz.dart';
import '../../domain/entities/partner.dart';
import '../../domain/repositories/auth_repository.dart';

class MockAuthRepositoryImpl implements AuthRepository {
  Partner? _currentPartner;

  @override
  Future<Either<String, void>> requestOtp(String phoneNumber) async {
    await Future.delayed(const Duration(seconds: 1));
    // Always succeed in mock
    return const Right(null);
  }

  @override
  Future<Either<String, Partner>> verifyOtp(
    String phoneNumber,
    String otp,
  ) async {
    await Future.delayed(const Duration(seconds: 1));

    if (otp == '123456') {
      // Mock constant OTP
      _currentPartner = Partner(
        id: '1',
        name: 'John Doe',
        phoneNumber: phoneNumber,
        rating: 4.8,
        level: PartnerLevel.silver,
        isOnline: false,
      );
      return Right(_currentPartner!);
    } else {
      return const Left('Invalid OTP. Use 123456');
    }
  }

  @override
  Future<Either<String, void>> logout() async {
    _currentPartner = null;
    return const Right(null);
  }

  @override
  Future<Option<Partner>> getCurrentPartner() async {
    return optionOf(_currentPartner);
  }
}
