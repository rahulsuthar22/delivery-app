import 'package:dartz/dartz.dart';
import '../../domain/entities/bazaar_product.dart';
import '../../domain/repositories/bazaar_repository.dart';

class MockBazaarRepositoryImpl implements BazaarRepository {
  @override
  Future<Either<String, List<BazaarProduct>>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const Right([
      BazaarProduct(
        id: '1',
        name: 'Professional Raincoat',
        description: 'Military grade waterproof raincoat for heavy moonsoon.',
        price: 899.0,
        category: 'Apparel',
      ),
      BazaarProduct(
        id: '2',
        name: 'Phone Mount V2',
        description: 'Vibration dampening universal motorcycle phone mount.',
        price: 450.0,
        category: 'Accessories',
      ),
      BazaarProduct(
        id: '3',
        name: 'Insulated Delivery Bag',
        description: 'Keep food hot for up to 3 hours. 40L capacity.',
        price: 1200.0,
        category: 'Equipment',
      ),
      BazaarProduct(
        id: '4',
        name: 'Safety Vest',
        description: 'High visibility reflective vest with pockets.',
        price: 299.0,
        category: 'Apparel',
      ),
    ]);
  }
}
