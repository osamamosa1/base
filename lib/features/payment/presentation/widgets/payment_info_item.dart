import 'package:flutter/material.dart';

import '../../../../core/utils/values/text_styles.dart';

class PaymentItemInfo extends StatelessWidget {
  const PaymentItemInfo({super.key, required this.title, required this.value});
  final String title, value;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyles.regular18(),
        ),
        Text(
          value,
          style: TextStyles.regular18(),
        )
      ],
    );
  }
}
