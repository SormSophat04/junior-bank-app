import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kid_bank_app/core/constants/app_color.dart';
import 'package:kid_bank_app/core/constants/app_image.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:get/get.dart';
import 'package:kid_bank_app/modules/scan/scan_controller.dart';
import 'package:kid_bank_app/core/widgets/custom_app_bar.dart';

class ScanView extends GetView<ScanController> {
  const ScanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Scan'),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Expanded(
          child: Container(
            height: 200,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: _buildScanCameraView(),
          ),
        ),
        const SizedBox(height: 30),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildButton(title: "Flash", icons: AppImage().transfer),
              _buildButton(title: "Update QR", icons: AppImage().transfer),
            ],
          ),
        ),
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildScanCameraView() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30.r),
      child: Stack(
        children: [
          MobileScanner(
            controller: controller.cameraController,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              if (barcodes.isNotEmpty) {
                final String? qrCodeValue = barcodes.first.rawValue;
                controller.onDetectQr(qrCodeValue);
              }
            },
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            top: 0,
            child: Padding(
              padding: EdgeInsets.all(30.dg),
              child: Image.asset(
                AppImage().scanFrame,
                color: AppColor.white.withAlpha(200),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton({String? title, String? icons}) {
    return Container(
      width: 140.w,
      height: 40.h,
      padding: EdgeInsets.all(4.r),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title ?? "",
            style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 10),
          Image.asset(icons ?? "", width: 20.w, height: 20.h),
        ],
      ),
    );
  }
}
