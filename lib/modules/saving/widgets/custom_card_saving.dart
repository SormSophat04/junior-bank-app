import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kid_bank_app/core/constants/app_image.dart';

class CustomCardSaving extends StatelessWidget {
  const CustomCardSaving({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [_buildInputCard(context), _buildStatsRow(context)],
    );
  }

  Widget _buildInputCard(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 140.h,
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 16.0.h),
      margin: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.0.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        color: Theme.of(context).colorScheme.primary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'Amount to save',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '\$0',
                style: TextStyle(
                  color: Colors.white.withAlpha(200),
                  fontSize: 40.sp,
                  fontFamily: 'ProtestStrike',
                ),
              ),
              Text(
                'Available: \$1,200.00',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Image.asset(AppImage().ninjaStand, height: 90.h, fit: BoxFit.contain),
        ],
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 10.0.h),
      child: Row(
        children: [
          Expanded(child: _buildStatCard(context, 'Total Saved', '\$1,000')),
          SizedBox(width: 16.w),
          Expanded(child: _buildStatCard(context, 'This month', '\$20')),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String amount) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 4.0.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: Colors.black,
              fontSize: 22.sp,
              fontFamily: 'ProtestStrike',
            ),
          ),
        ],
      ),
    );
  }
}
