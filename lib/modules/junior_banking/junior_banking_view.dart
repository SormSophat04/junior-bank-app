import 'package:flutter/material.dart';
import 'package:kid_bank_app/core/widgets/custom_app_bar.dart';

class JuniorBankingView extends StatelessWidget {
  const JuniorBankingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Junior Banking'),
      body: const Center(
        child: Text(
          'Junior Banking Screen',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
