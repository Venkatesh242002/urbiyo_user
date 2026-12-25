import 'package:flutter/material.dart';
import 'package:vlr/services/custom_text.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomText("Categories Screen"),
      ),
    );
  }
}
