import 'package:flutter/material.dart';
import 'package:kid_bank_app/core/widgets/custom_app_bar.dart';
import 'package:kid_bank_app/modules/saving/widgets/custom_card_saving.dart';

class SavingView extends StatelessWidget {
  const SavingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Saving'),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomCardSaving(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
