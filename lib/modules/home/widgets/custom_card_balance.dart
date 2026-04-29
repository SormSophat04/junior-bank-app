import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kid_bank_app/core/constants/app_color.dart';
import 'package:kid_bank_app/core/constants/app_image.dart';
import 'package:kid_bank_app/modules/home/home_controller.dart';

class CustomCardBalance extends StatelessWidget {
  const CustomCardBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        height: 150.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [_buildBalanceInfo(), _buildAvatar()],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Image.asset(AppImage().flower, height: 70.h),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: const EdgeInsets.only(left: 30.0),
            child: ShakeY(
              from: 5,
              duration: const Duration(seconds: 5),
              infinite: true,
              child: Image.asset(AppImage().ninjaSit, height: 70.h),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceInfo() {
    return Container(
      margin: EdgeInsets.only(left: 16.w, top: 16.h, bottom: 16.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Junior Account',
            style: TextStyle(
              color: AppColor.white,
              fontSize: 22.sp,
              fontFamily: 'ProtestStrike',
            ),
          ),
          Spacer(),
          Text(
            'Current Balance',
            style: TextStyle(
              color: AppColor.white,
              fontSize: 10.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '\$4,100.00',
            style: TextStyle(
              color: AppColor.white,
              fontSize: 24.sp,
              fontFamily: 'ProtestStrike',
            ),
          ),
          SizedBox(height: 4.h),
          Row(
            children: [
              Container(
                child: Column(
                  children: [
                    Text(
                      'this month',
                      style: TextStyle(
                        color: AppColor.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '+\$500.00',
                      style: TextStyle(
                        color: AppColor.green,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 20.w),
              Container(
                child: Column(
                  children: [
                    Text(
                      'Saving Goal',
                      style: TextStyle(
                        color: AppColor.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '82%',
                      style: TextStyle(
                        color: AppColor.green,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
