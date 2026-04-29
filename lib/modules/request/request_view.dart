import 'package:flutter/material.dart';
import 'package:kid_bank_app/core/widgets/custom_app_bar.dart';

class RequestView extends StatelessWidget {
  const RequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Request'),
      body: const Center(
        child: Text(
          'Request Screen',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
