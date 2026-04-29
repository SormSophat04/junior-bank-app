import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kid_bank_app/core/constants/app_image.dart';

class CustomCardGoal extends StatelessWidget {
  const CustomCardGoal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 134.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Saved for Goals',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontFamily: 'ProtestStrike',
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total balance',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '\$100',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26.sp,
                      fontFamily: 'ProtestStrike',
                    ),
                  ),
                  SizedBox(height: 12.0),
                  Text(
                    '2 active goals',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 70.h,
                child: Image.asset(AppImage().ninjaStand, fit: BoxFit.cover),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
