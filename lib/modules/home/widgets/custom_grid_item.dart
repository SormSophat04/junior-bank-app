import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kid_bank_app/core/constants/app_color.dart';
import 'package:kid_bank_app/modules/home/home_controller.dart';

class CustomGridItem extends StatelessWidget {
  const CustomGridItem({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        final Color tileColor = Theme.of(context).colorScheme.primary;
        return GridView.builder(
          shrinkWrap: true,
          padding: const EdgeInsets.all(12.0),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.gridItem.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8.0,
            crossAxisSpacing: 8.0,
          ),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              Get.toNamed(controller.gridItem[index]['route']);
            },
            child: Container(
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                color: tileColor,
              ),
              child: Image.asset(
                controller.gridItem[index]['icon'],
                color: AppColor.white,
              ),
            ),
          ),
        );
      },
    );
  }
}
