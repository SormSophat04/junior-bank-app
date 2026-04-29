import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kid_bank_app/modules/home/home_controller.dart';
import 'package:kid_bank_app/modules/home/widgets/custom_card_balance.dart';
import 'package:kid_bank_app/modules/home/widgets/custom_grid_item.dart';
import 'package:kid_bank_app/modules/home/widgets/custom_saving_goal.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Kid Bank'),
          actions: [
            IconButton(
              onPressed: controller.toggleThemeMode,
              tooltip: controller.isBoyMode
                  ? 'Switch to Girl Mode'
                  : 'Switch to Boy Mode',
              icon: Icon(controller.isBoyMode ? Icons.male : Icons.female),
            ),
          ],
        ),
        body: _body(),
      ),
    );
  }

  Widget _body() {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            const CustomCardBalance(),
            // const SizedBox(height: 10),
            const CustomGridItem(),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Text(
                    'Your Saving Goals',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            _goalListView(),
          ],
        ),
      ),
    );
  }
}

Widget _goalListView() {
  return ListView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: 5,
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    itemBuilder: (context, index) => const CustomSavingGoal(),
  );
}
