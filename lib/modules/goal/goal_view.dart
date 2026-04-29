import 'package:flutter/material.dart';
import 'package:kid_bank_app/core/widgets/custom_app_bar.dart';
import 'package:kid_bank_app/modules/goal/widgets/custom_card_goal.dart';
import 'package:kid_bank_app/modules/goal/widgets/custom_goal_level_2.dart';

class GoalView extends StatelessWidget {
  const GoalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Saving Goals'),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          SizedBox(height: 16.0),
          CustomCardGoal(),
          SizedBox(height: 16.0),
          _buildGoalListView(),
          SizedBox(height: 80.0),
        ],
      ),
    );
  }

  Widget _buildGoalListView() {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 5,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemBuilder: (context, index) {
        return CustomGoalLevel2();
      },
    );
  }
}
