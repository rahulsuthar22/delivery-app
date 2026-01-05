import 'package:dartz/dartz.dart';
import '../../domain/entities/offer.dart';
import '../../domain/repositories/offers_repository.dart';

class MockOffersRepositoryImpl implements OffersRepository {
  @override
  Future<Either<String, List<Offer>>> getActiveOffers() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return Right([
      Offer(
        id: '1',
        title: 'Weekend Bonus',
        description:
            'Earn extra ₹500 on completing 20 deliveries this weekend.',
        code: 'WEEKEND500',
        expiryDate: DateTime.now().add(const Duration(days: 2)),
        type: 'incentive',
      ),
      Offer(
        id: '2',
        title: 'Fuel Discount',
        description: 'Get 10% off on fuel at partnered HP Petrol Pumps.',
        code: 'FUELPARTNER',
        expiryDate: DateTime.now().add(const Duration(days: 30)),
        type: 'partnership',
      ),
      Offer(
        id: '3',
        title: 'Rainy Day Surge',
        description: 'Extra ₹20 per order during rain in your zone.',
        code: 'RAINY20',
        expiryDate: DateTime.now().add(const Duration(hours: 5)),
        type: 'incentive',
      ),
    ]);
  }
}
