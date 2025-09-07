import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '/core/utils/values/text_styles.dart';
import '/core/widgets/gaps.dart';

class NotificationItemWidget extends StatelessWidget {
  final String itemTitel;
  final String itemDetails;
  final String itemTime;

  const NotificationItemWidget({
    super.key,
    required this.itemTitel,
    required this.itemDetails,
    required this.itemTime,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          itemTitel,
          style: TextStyles.bold18(),
        ),

        const Spacer(),
        Gaps.vGap10,
        Text(
          '$itemTimeد ',
          style: TextStyles.regular14(),
        )
      ],
    );
  }
}
