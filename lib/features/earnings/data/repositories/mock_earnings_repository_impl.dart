import 'package:dartz/dartz.dart';
import '../../domain/entities/earnings_summary.dart';
import '../../domain/repositories/earnings_repository.dart';

class MockEarningsRepositoryImpl implements EarningsRepository {
  @override
  Future<Either<String, EarningsSummary>> getEarningsSummary() async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(
      EarningsSummary(
        weeklyEarnings: 4520.50,
        pocketBalance: 1250.00,
        tipsBalance: 320.00,
        totalOrders: 42,
        recentTransactions: [
          Transaction(
            id: '1',
            title: 'Order Earnings #1234',
            amount: 45.00,
            date: DateTime.now().subtract(const Duration(hours: 2)),
            type: 'pocket',
          ),
          Transaction(
            id: '2',
            title: 'Tip Received',
            amount: 20.00,
            date: DateTime.now().subtract(const Duration(hours: 4)),
            type: 'tip',
          ),
          Transaction(
            id: '3',
            title: 'Weekly Payout',
            amount: -3000.00,
            date: DateTime.now().subtract(const Duration(days: 1)),
            type: 'payout',
          ),
          Transaction(
            id: '4',
            title: 'Adjustment',
            amount: -5.00,
            date: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
            type: 'deduction',
          ),
        ],
      ),
    );
  }

  @override
  Future<Either<String, void>> withdrawAmount(double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    return const Right(null);
  }
}
