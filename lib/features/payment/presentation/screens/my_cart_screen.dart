
import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_appBar.dart';
import '../widgets/my_cart_view_body.dart';

class MyCartScreen extends StatelessWidget {
  const MyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(title: 'My Cart'),
      body:  MyCartScreenBody(),
    );
  }
}