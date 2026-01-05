import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/offers_bloc.dart';
import '../../domain/entities/offer.dart';

class OffersPage extends StatelessWidget {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offers')),
      body: BlocBuilder<OffersBloc, OffersState>(
        builder: (context, state) {
          if (state.status == OffersStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.offers.isEmpty) {
            return const Center(child: Text('No active offers for now'));
          }
          return RefreshIndicator(
            onRefresh: () async {
              context.read<OffersBloc>().add(FetchOffers());
            },
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: state.offers.length,
              itemBuilder: (context, index) {
                return OfferCard(offer: state.offers[index]);
              },
            ),
          );
        },
      ),
    );
  }
}

class OfferCard extends StatelessWidget {
  final Offer offer;
  const OfferCard({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: _getTypeColor(offer.type).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  offer.type.toUpperCase(),
                  style: TextStyle(
                    color: _getTypeColor(offer.type),
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                'Expires ${DateFormat('dd MMM').format(offer.expiryDate)}',
                style: TextStyle(fontSize: 11.sp, color: AppColors.textHint),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            offer.title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            offer.description,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Code copied to clipboard!')),
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Row(
                    children: [
                      Text(
                        offer.code,
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'monospace',
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(Icons.copy, color: AppColors.primary, size: 14.sp),
                    ],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: const Text('CLAIM NOW'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'incentive':
        return AppColors.secondary;
      case 'partnership':
        return AppColors.info;
      default:
        return AppColors.primary;
    }
  }
}
