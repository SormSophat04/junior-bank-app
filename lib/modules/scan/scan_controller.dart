import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanController extends GetxController {
  var isScanning = true.obs;
  final MobileScannerController cameraController = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
  );

  @override
  void onClose() {
    cameraController.dispose();
    super.onClose();
  }

  void toggleFlash() {
    cameraController.toggleTorch();
  }

  void onDetectQr(String? qrCode) {
    if (qrCode != null && isScanning.value) {
      isScanning.value = false;
      debugPrint('Scanned QR Code: $qrCode');
      Get.snackbar('QR Code Detected', qrCode, snackPosition: SnackPosition.BOTTOM);
      
      // Delay before allowing to scan again
      Future.delayed(const Duration(seconds: 3), () {
        isScanning.value = true;
      });
    }
  }
}
