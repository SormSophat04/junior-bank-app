import 'package:flutter/material.dart';
import 'package:kid_bank_app/core/widgets/custom_app_bar.dart';

class WalletView extends StatelessWidget {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Wallet'),
      body: const Center(
        child: Text(
          'Wallet Screen',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
