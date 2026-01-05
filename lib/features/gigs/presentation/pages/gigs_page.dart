import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/gigs_bloc.dart';
import '../../domain/entities/gig.dart';

class GigsPage extends StatelessWidget {
  const GigsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Gigs'),
          bottom: TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: const [
              Tab(text: 'Available'),
              Tab(text: 'My Gigs'),
            ],
          ),
        ),
        body: const TabBarView(children: [AvailableGigsTab(), MyGigsTab()]),
      ),
    );
  }
}

class AvailableGigsTab extends StatelessWidget {
  const AvailableGigsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildDatePicker(context),
        _buildZoneFilter(context),
        Expanded(
          child: BlocBuilder<GigsBloc, GigsState>(
            builder: (context, state) {
              if (state.status == GigsStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              final gigs = state.filteredAvailableGigs;
              if (gigs.isEmpty) {
                return const Center(
                  child: Text('No gigs available for this selection'),
                );
              }
              return ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: gigs.length,
                itemBuilder: (context, index) {
                  return GigCard(gig: gigs[index], isBookable: true);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    return BlocBuilder<GigsBloc, GigsState>(
      builder: (context, state) {
        return Container(
          height: 80.h,
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: 7,
            itemBuilder: (context, index) {
              final date = DateTime.now().add(Duration(days: index));
              final isSelected =
                  state.selectedDate.day == date.day &&
                  state.selectedDate.month == date.month;

              return GestureDetector(
                onTap: () {
                  context.read<GigsBloc>().add(FetchAvailableGigs(date));
                },
                child: Container(
                  width: 50.w,
                  margin: EdgeInsets.only(right: 12.w),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : Colors.white10,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat('E').format(date).toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        date.day.toString(),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildZoneFilter(BuildContext context) {
    return BlocBuilder<GigsBloc, GigsState>(
      builder: (context, state) {
        if (state.uniqueZones.isEmpty) return const SizedBox.shrink();

        return Container(
          height: 40.h,
          margin: EdgeInsets.symmetric(vertical: 4.h),
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              FilterChip(
                label: const Text('All Zones'),
                selected: state.selectedZone == null,
                onSelected: (_) =>
                    context.read<GigsBloc>().add(const SelectZoneEvent(null)),
                selectedColor: AppColors.primary.withValues(alpha: 0.2),
                checkmarkColor: AppColors.primary,
                backgroundColor: AppColors.surface,
              ),
              SizedBox(width: 8.w),
              ...state.uniqueZones.map(
                (zone) => Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: FilterChip(
                    label: Text(zone),
                    selected: state.selectedZone == zone,
                    onSelected: (_) =>
                        context.read<GigsBloc>().add(SelectZoneEvent(zone)),
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    checkmarkColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class MyGigsTab extends StatefulWidget {
  const MyGigsTab({super.key});

  @override
  State<MyGigsTab> createState() => _MyGigsTabState();
}

class _MyGigsTabState extends State<MyGigsTab> {
  @override
  void initState() {
    super.initState();
    context.read<GigsBloc>().add(FetchBookedGigs());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GigsBloc, GigsState>(
      builder: (context, state) {
        if (state.status == GigsStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.bookedGigs.isEmpty) {
          return const Center(child: Text('No gigs booked yet'));
        }
        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: state.bookedGigs.length,
          itemBuilder: (context, index) {
            return GigCard(gig: state.bookedGigs[index], isBookable: false);
          },
        );
      },
    );
  }
}

class GigCard extends StatelessWidget {
  final Gig gig;
  final bool isBookable;

  const GigCard({super.key, required this.gig, required this.isBookable});

  @override
  Widget build(BuildContext context) {
    final startTimeStr = DateFormat('hh:mm a').format(gig.startTime);
    final endTimeStr = DateFormat('hh:mm a').format(gig.endTime);
    final duration = gig.endTime.difference(gig.startTime).inHours;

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
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  gig.zoneName,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                '₹${gig.basePay}',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              const Icon(
                Icons.access_time,
                color: AppColors.textSecondary,
                size: 16,
              ),
              SizedBox(width: 8.w),
              Text(
                '$startTimeStr - $endTimeStr ($duration hr)',
                style: TextStyle(color: Colors.white, fontSize: 14.sp),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (isBookable) {
                  context.read<GigsBloc>().add(BookGigEvent(gig.id));
                } else {
                  context.read<GigsBloc>().add(CancelGigEvent(gig.id));
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isBookable
                    ? AppColors.primary
                    : AppColors.error.withValues(alpha: 0.1),
                foregroundColor: isBookable ? Colors.white : AppColors.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 0,
              ),
              child: Text(isBookable ? 'BOOK GIG' : 'CANCEL GIG'),
            ),
          ),
        ],
      ),
    );
  }
}
