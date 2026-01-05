import 'package:dartz/dartz.dart';
import '../entities/offer.dart';

abstract class OffersRepository {
  Future<Either<String, List<Offer>>> getActiveOffers();
}
