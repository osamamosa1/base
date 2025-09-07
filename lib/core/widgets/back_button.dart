import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/injection_container.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        height: 38.h,
        width: 38.w,
        decoration: BoxDecoration(
          color: colors.backGround,
          borderRadius: BorderRadius.circular(6.0.r),
        ),
        child: Icon(
          AppLocalizations.of(context)!.isArLocale
              ? Icons.arrow_back_ios_new_rounded
              : Icons.arrow_forward_ios_outlined,
          size: 24.w,
          color: colors.textColor,
        ),
      ),
    );
  }
}

// Container(
//                       height: 35.h,
//                       width: 35.w,
//                       decoration: BoxDecoration(
//                         color: MyColors.arrowBackGrey,
//                         borderRadius: BorderRadius.circular(6.0.r),
//                       ),
//                       child: Icon(Icons.arrow_back_ios_new_outlined,),
//                     ),
