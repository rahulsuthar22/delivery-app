import 'package:get_it/get_it.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/data/repositories/mock_auth_repository_impl.dart';
import '../../features/earnings/domain/repositories/earnings_repository.dart';
import '../../features/earnings/data/repositories/mock_earnings_repository_impl.dart';
import '../../features/gigs/domain/repositories/gigs_repository.dart';
import '../../features/gigs/data/repositories/mock_gigs_repository_impl.dart';
import '../../features/offers/domain/repositories/offers_repository.dart';
import '../../features/offers/data/repositories/mock_offers_repository_impl.dart';
import '../../features/bazaar/domain/repositories/bazaar_repository.dart';
import '../../features/bazaar/data/repositories/mock_bazaar_repository_impl.dart';
import 'package:odoo_delivery_app/features/orders/domain/repositories/orders_repository.dart';
import 'package:odoo_delivery_app/features/orders/data/repositories/mock_orders_repository_impl.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => MockAuthRepositoryImpl());
  sl.registerLazySingleton<EarningsRepository>(
    () => MockEarningsRepositoryImpl(),
  );
  sl.registerLazySingleton<GigsRepository>(() => MockGigsRepositoryImpl());
  sl.registerLazySingleton<OffersRepository>(() => MockOffersRepositoryImpl());
  sl.registerLazySingleton<BazaarRepository>(() => MockBazaarRepositoryImpl());
  sl.registerLazySingleton<OrdersRepository>(() => MockOrdersRepositoryImpl());
}
