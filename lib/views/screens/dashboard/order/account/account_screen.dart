import 'package:flutter/material.dart';
import 'package:vlr/services/custom_text.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomText("account scree"),
      ),
    );
  }
}
