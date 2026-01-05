import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String type; // 'payout', 'pocket', 'tip', 'deduction'

  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
  });

  @override
  List<Object?> get props => [id, title, amount, date, type];
}

class EarningsSummary extends Equatable {
  final double weeklyEarnings;
  final double pocketBalance;
  final double tipsBalance;
  final int totalOrders;
  final List<Transaction> recentTransactions;

  const EarningsSummary({
    required this.weeklyEarnings,
    required this.pocketBalance,
    required this.tipsBalance,
    required this.totalOrders,
    required this.recentTransactions,
  });

  @override
  List<Object?> get props => [
    weeklyEarnings,
    pocketBalance,
    tipsBalance,
    totalOrders,
    recentTransactions,
  ];
}
