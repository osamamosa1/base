
import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_appBar.dart';
import '../widgets/thank_you_view_body.dart';

class ThankYouView extends StatelessWidget {
  const ThankYouView({super.key ,required this.amount});
final String amount;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context: context),
      body: Transform.translate(
          offset: const Offset(0, -16), child:  ThankYouViewBody(amount:amount)),
    );
  }
}