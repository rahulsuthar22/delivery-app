import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:odoo_delivery_app/core/constants/app_colors.dart';
import 'package:odoo_delivery_app/features/orders/domain/entities/delivery_order.dart';
import 'package:odoo_delivery_app/features/orders/presentation/bloc/order_feed_bloc.dart';

class ActiveOrderPage extends StatefulWidget {
  final DeliveryOrder order;

  const ActiveOrderPage({super.key, required this.order});

  @override
  State<ActiveOrderPage> createState() => _ActiveOrderPageState();
}

class _ActiveOrderPageState extends State<ActiveOrderPage> {
  GoogleMapController? _mapController;
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _initMarkers();
  }

  void _initMarkers() {
    _markers.add(
      Marker(
        markerId: const MarkerId('pickup'),
        position: LatLng(
          widget.order.pickupLocation.latitude,
          widget.order.pickupLocation.longitude,
        ),
        infoWindow: const InfoWindow(title: 'Pickup'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ),
    );
    _markers.add(
      Marker(
        markerId: const MarkerId('drop'),
        position: LatLng(
          widget.order.dropLocation.latitude,
          widget.order.dropLocation.longitude,
        ),
        infoWindow: const InfoWindow(title: 'Drop'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    );
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    _fitBounds();
  }

  void _fitBounds() {
    if (_mapController == null) return;

    final pickup = LatLng(
      widget.order.pickupLocation.latitude,
      widget.order.pickupLocation.longitude,
    );
    final drop = LatLng(
      widget.order.dropLocation.latitude,
      widget.order.dropLocation.longitude,
    );

    final bounds = LatLngBounds(
      southwest: LatLng(
        pickup.latitude < drop.latitude ? pickup.latitude : drop.latitude,
        pickup.longitude < drop.longitude ? pickup.longitude : drop.longitude,
      ),
      northeast: LatLng(
        pickup.latitude > drop.latitude ? pickup.latitude : drop.latitude,
        pickup.longitude > drop.longitude ? pickup.longitude : drop.longitude,
      ),
    );

    _mapController!.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100.w));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Map Background
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(
                widget.order.pickupLocation.latitude,
                widget.order.pickupLocation.longitude,
              ),
              zoom: 14,
            ),
            onMapCreated: _onMapCreated,
            markers: _markers,
            myLocationEnabled: true,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),

          // 2. Back Overlay for readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.1),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.8),
                  ],
                  stops: const [0, 0.4, 0.85],
                ),
              ),
            ),
          ),

          // 3. Bottom Order Detail Card
          _buildActiveOrderSheet(context),
        ],
      ),
    );
  }

  Widget _buildActiveOrderSheet(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        margin: EdgeInsets.all(16.w),
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Status Header
            Row(
              children: [
                _buildStatusBadge(),
                const Spacer(),
                Text(
                  widget.order.orderNumber,
                  style: TextStyle(
                    color: AppColors.textHint,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),

            // Main Info
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getStepTitle(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _getStepAddress(),
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${widget.order.estimatedTime.toInt()}',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        'MINS',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            // Actions
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {}, // Navigate
                    icon: const Icon(Icons.navigation),
                    label: const Text('NAVIGATE'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.05),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  flex: 2,
                  child: BlocBuilder<OrderFeedBloc, OrderFeedState>(
                    builder: (context, state) {
                      final isProcessing =
                          state.processingOrderId == widget.order.id;
                      return ElevatedButton(
                        onPressed: isProcessing
                            ? null
                            : () => _onMainAction(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: isProcessing
                            ? SizedBox(
                                height: 20.h,
                                width: 20.h,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _getMainActionText(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            // Support Button
            TextButton(
              onPressed: () {},
              child: Text(
                'NEED HELP?',
                style: TextStyle(
                  color: AppColors.textHint,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    Color color;
    String text;

    switch (widget.order.status) {
      case OrderStatus.assigned:
        color = AppColors.secondary;
        text = 'EN ROUTE TO PICKUP';
        break;
      case OrderStatus.picked:
        color = AppColors.warning;
        text = 'OUT FOR DELIVERY';
        break;
      case OrderStatus.delivered:
        color = AppColors.success;
        text = 'DELIVERED';
        break;
      default:
        color = AppColors.textHint;
        text = 'UNKNOWN';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  String _getStepTitle() {
    if (widget.order.status == OrderStatus.assigned) {
      return widget.order.restaurantName;
    }
    return 'Customer Location';
  }

  String _getStepAddress() {
    if (widget.order.status == OrderStatus.assigned) {
      return widget.order.pickupLocation.address;
    }
    return widget.order.dropLocation.address;
  }

  String _getMainActionText() {
    switch (widget.order.status) {
      case OrderStatus.assigned:
        return 'ARRIVED AT PICKUP';
      case OrderStatus.picked:
        return 'ORDER DELIVERED';
      default:
        return 'CONTINUE';
    }
  }

  void _onMainAction(BuildContext context) {
    final bloc = context.read<OrderFeedBloc>();
    if (widget.order.status == OrderStatus.assigned) {
      // For mock logic, we'll jump to 'picked' then 'delivered'
      bloc.add(UpdateOrderStatus(widget.order.id, OrderStatus.picked));
    } else if (widget.order.status == OrderStatus.picked) {
      bloc.add(UpdateOrderStatus(widget.order.id, OrderStatus.delivered));
    }
  }
}
