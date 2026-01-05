import 'package:dartz/dartz.dart';
import '../entities/partner.dart';

abstract class AuthRepository {
  Future<Either<String, void>> requestOtp(String phoneNumber);
  Future<Either<String, Partner>> verifyOtp(String phoneNumber, String otp);
  Future<Either<String, void>> logout();
  Future<Option<Partner>> getCurrentPartner();
}
