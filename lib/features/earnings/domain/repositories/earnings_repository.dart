import 'package:dartz/dartz.dart';
import '../entities/earnings_summary.dart';

abstract class EarningsRepository {
  Future<Either<String, EarningsSummary>> getEarningsSummary();
  Future<Either<String, void>> withdrawAmount(double amount);
}
