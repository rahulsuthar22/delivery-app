import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/home_bloc.dart';
import '../../../orders/presentation/pages/order_feed_page.dart';
import '../../../orders/presentation/pages/active_order_page.dart';
import '../../../orders/presentation/bloc/order_feed_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }

  Future<void> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  void _centerMap() {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(_initialPosition),
    );
  }

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(12.9716, 77.5946), // Bangalore
    zoom: 14,
  );

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc(),
      child: Scaffold(
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, homeState) {
            return BlocBuilder<OrderFeedBloc, OrderFeedState>(
              builder: (context, orderState) {
                // If there's an active order and partner is online, show ActiveOrderPage
                if (homeState.isOnline && orderState.activeOrder != null) {
                  return ActiveOrderPage(order: orderState.activeOrder!);
                }

                return Stack(
                  children: [
                    // 1. Google Map (Always in background)
                    _buildGoogleMap(),

                    // 2. Conditional Overlay: Map UI or Order Feed
                    if (homeState.isOnline)
                      const OrderFeedPage()
                    else
                      _buildOfflineOverlay(),

                    // 3. Custom Top Bar (Sticky on top of everything)
                    _buildTopBar(),

                    // 4. Hotspot Status Banner (Only for offline mode)
                    if (!homeState.isOnline) _buildStatusBanner(),

                    // 5. Floating Action Buttons (Only for offline mode)
                    if (!homeState.isOnline) _buildFloatingActions(),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildGoogleMap() {
    return GoogleMap(
      initialCameraPosition: _initialPosition,
      onMapCreated: _onMapCreated,
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
      style: null,
    );
  }

  Widget _buildOfflineOverlay() {
    return Container(
      color: Colors.black.withValues(alpha: 0.4),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.9),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: Icon(
                Icons.location_off_outlined,
                size: 40.sp,
                color: Colors.white54,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'You are Offline',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Go online to start receiving orders',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Profile & Rating
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, authState) {
                final partner = authState.partner;
                return GestureDetector(
                  onTap: () => context.push('/profile'),
                  child: Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(30.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18.r,
                          backgroundColor: AppColors.primary,
                          child: const Icon(Icons.person, color: Colors.white),
                        ),
                        SizedBox(width: 8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              partner?.name ?? 'Loading...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: AppColors.gold,
                                  size: 10.sp,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  partner?.rating.toString() ?? '0.0',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 10.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 12.w),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Online / Offline Switch
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return GestureDetector(
                  onTap: () {
                    context.read<HomeBloc>().add(HomeToggleOnlineStatus());
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: state.isOnline
                          ? AppColors.secondary
                          : AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(25.r),
                      boxShadow: [
                        BoxShadow(
                          color:
                              (state.isOnline
                                      ? AppColors.secondary
                                      : Colors.black)
                                  .withValues(alpha: 0.3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          state.isOnline ? Icons.flash_on : Icons.flash_off,
                          color: Colors.white,
                          size: 16.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          state.isOnline ? 'ONLINE' : 'OFFLINE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBanner() {
    return Positioned(
      top: 100.h,
      left: 16.w,
      right: 16.w,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: AppColors.warning),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                'No hotspots available near you. Move to a busier area.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingActions() {
    return Positioned(
      bottom: 20.h,
      right: 16.w,
      child: Column(
        children: [
          FloatingActionButton.small(
            onPressed: () {},
            backgroundColor: AppColors.surface,
            child: const Icon(Icons.notifications_none, color: Colors.white),
          ),
          SizedBox(height: 8.h),
          FloatingActionButton.small(
            onPressed: _centerMap,
            backgroundColor: AppColors.surface,
            child: const Icon(Icons.my_location, color: Colors.white),
          ),
          SizedBox(height: 8.h),
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.navigation, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
