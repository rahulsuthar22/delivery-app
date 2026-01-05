import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/di/injection.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/earnings/presentation/bloc/earnings_bloc.dart';
import 'features/gigs/presentation/bloc/gigs_bloc.dart';
import 'features/offers/presentation/bloc/offers_bloc.dart';
import 'features/bazaar/presentation/bloc/bazaar_bloc.dart';
import 'features/orders/presentation/bloc/order_feed_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  GoRouter? _router;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              AuthBloc(authRepository: di.sl())..add(AuthAppStarted()),
        ),
        BlocProvider(
          create: (_) =>
              EarningsBloc(earningsRepository: di.sl())
                ..add(FetchEarningsSummary()),
        ),
        BlocProvider(
          create: (_) =>
              GigsBloc(gigsRepository: di.sl())
                ..add(FetchAvailableGigs(DateTime.now())),
        ),
        BlocProvider(
          create: (_) =>
              OffersBloc(offersRepository: di.sl())..add(FetchOffers()),
        ),
        BlocProvider(
          create: (_) =>
              BazaarBloc(bazaarRepository: di.sl())..add(FetchBazaarProducts()),
        ),
        BlocProvider(
          create: (_) =>
              OrderFeedBloc(ordersRepository: di.sl())..add(WatchOrderFeed()),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          // Initialize router once with the Bloc from context
          _router ??= AppRouter.createRouter(context.read<AuthBloc>());

          return MaterialApp.router(
            title: 'Partner App',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.dark,
            routerConfig: _router!,
          );
        },
      ),
    );
  }
}
