import 'package:flutter/material.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';

class OrContinueWidget extends StatelessWidget {
  const OrContinueWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: context.dividerColor,
            thickness: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: CustomText(
            "Or continue with",
            style: Helper(context).textTheme.bodyMedium,
          ),
        ),
        Expanded(
          child: Divider(
            color: context.dividerColor,
            thickness: 1,
          ),
        )
      ],
    );
  }
}
