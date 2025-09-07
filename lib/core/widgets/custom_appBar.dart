import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/values/text_styles.dart';

AppBar buildAppBar({final String? title,BuildContext? context}) {
  return AppBar(
    leading: Center(
      child: IconButton(icon: Icon(Icons.arrow_back_ios),onPressed: (){
        if(context!=null) {
          Navigator.pop(context);
        }
      },),
    ),
    elevation: 0,
    backgroundColor: Colors.transparent,
    centerTitle: true,
    title: Text(
      title ?? '',
      textAlign: TextAlign.center,
      style: TextStyles.regular22(),
    ),
  );
}