import 'package:flutter/material.dart';
import 'package:vlr/services/custom_text.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomText("Order screen"),
      ),
    );
  }
}
