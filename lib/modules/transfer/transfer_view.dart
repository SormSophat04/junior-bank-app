import 'package:flutter/material.dart';
import 'package:kid_bank_app/core/widgets/custom_app_bar.dart';

class TransferView extends StatelessWidget {
  const TransferView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Transfer'),
      body: const Center(
        child: Text(
          'Transfer Screen',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
