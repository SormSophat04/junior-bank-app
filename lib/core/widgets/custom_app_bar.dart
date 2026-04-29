import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kid_bank_app/core/constants/app_image.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? icon;
  final VoidCallback? onIconPressed;
  const CustomAppBar({
    super.key,
    required this.title,
    this.icon,
    this.onIconPressed,
  });

  @override
  Size get preferredSize => Size.fromHeight(80.h);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PreferredSize(
        preferredSize: preferredSize,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: Get.back,
                child: Container(
                  height: 20.h,
                  width: 20.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImage().back),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Theme.of(context).colorScheme.secondary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontFamily: 'ProtestStrike',
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              Container(
                height: 30.h,
                width: 30.w,
                decoration: BoxDecoration(),
                child: icon != null
                    ? GestureDetector(
                        onTap: onIconPressed,
                        child: Image.asset(
                          icon!,
                          color: Theme.of(context).colorScheme.secondary,
                          height: 20.h,
                          width: 20.w,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
