import 'package:dartz/dartz.dart';
import '../entities/bazaar_product.dart';

abstract class BazaarRepository {
  Future<Either<String, List<BazaarProduct>>> getProducts();
}
